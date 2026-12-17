# `CodeGraph DB Schema`

![Jobs倾情奉献](https://picsum.photos/1500/400 "Jobs出品，必属精品")

[toc]

---

## 🔥 <font id=前言>前言</font>

本文件用于排查 `codegraph.db` 的表结构，不直接作为架构文档阅读。

## 一、数据表

```text
edges                  nodes_fts_data                object_members_fts_data
files                  nodes_fts_docsize             object_members_fts_idx
name_segment_vocab     nodes_fts_idx                 project_metadata
nodes                  object_members                schema_versions
nodes_fts              object_members_fts            synthesis_inputs
nodes_fts_config       object_members_fts_config     unresolved_refs
```

## 二、Schema

```sql
CREATE UNIQUE INDEX idx_edges_identity
  ON edges(source, target, kind, IFNULL(line, -1), IFNULL(col, -1))
CREATE INDEX idx_edges_kind ON edges(kind)
CREATE INDEX idx_edges_provenance ON edges(provenance)
CREATE INDEX idx_edges_source_kind ON edges(source, kind)
CREATE INDEX idx_edges_synthesis_site ON edges(CASE WHEN json_valid(metadata) THEN json_extract(metadata, '$.registeredAt') END)
    WHERE CASE WHEN json_valid(metadata) THEN json_extract(metadata, '$.synthesizedBy') END IS NOT NULL
CREATE INDEX idx_edges_target_kind ON edges(target, kind)
CREATE INDEX idx_files_generated ON files(path) WHERE generated = 1
CREATE INDEX idx_files_language ON files(language)
CREATE INDEX idx_files_modified_at ON files(modified_at)
CREATE INDEX idx_nodes_file_line ON nodes(file_path, start_line)
CREATE INDEX idx_nodes_file_path ON nodes(file_path)
CREATE INDEX idx_nodes_kind ON nodes(kind, file_path, start_line, id)
CREATE INDEX idx_nodes_language ON nodes(language)
CREATE INDEX idx_nodes_lower_name ON nodes(lower(name))
CREATE INDEX idx_nodes_name ON nodes(name)
CREATE INDEX idx_nodes_qualified_name ON nodes(qualified_name)
CREATE INDEX idx_unresolved_failed_import_name ON unresolved_refs(reference_kind, reference_name) WHERE status = 'failed' AND reference_kind = 'imports'
CREATE INDEX idx_unresolved_failed_import_tail ON unresolved_refs(reference_kind, name_tail) WHERE status = 'failed' AND reference_kind = 'imports'
CREATE INDEX idx_unresolved_failed_module_member ON unresolved_refs(status, substr(reference_name, length(rtrim(reference_name, replace(reference_name, '.', ''))) + 1)) WHERE status = 'failed' AND name_tail GLOB 'module:*'
CREATE INDEX idx_unresolved_failed_module_name ON unresolved_refs(status, reference_name) WHERE status = 'failed' AND name_tail GLOB 'module:*'
CREATE INDEX idx_unresolved_failed_tail ON unresolved_refs(name_tail) WHERE status = 'failed'
CREATE INDEX idx_unresolved_file_path ON unresolved_refs(file_path)
CREATE INDEX idx_unresolved_from_name ON unresolved_refs(from_node_id, reference_name)
CREATE INDEX idx_unresolved_from_node ON unresolved_refs(from_node_id)
CREATE INDEX idx_unresolved_name ON unresolved_refs(reference_name)
CREATE INDEX idx_unresolved_status ON unresolved_refs(status)
CREATE TABLE edges (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    source TEXT NOT NULL,
    target TEXT NOT NULL,
    kind TEXT NOT NULL,
    metadata TEXT, -- JSON object
    line INTEGER,
    col INTEGER,
    provenance TEXT DEFAULT NULL,
    FOREIGN KEY (source) REFERENCES nodes(id) ON DELETE CASCADE,
    FOREIGN KEY (target) REFERENCES nodes(id) ON DELETE CASCADE
)
CREATE TABLE files (
    path TEXT PRIMARY KEY,
    content_hash TEXT NOT NULL,
    language TEXT NOT NULL,
    size INTEGER NOT NULL,
    modified_at INTEGER NOT NULL,
    indexed_at INTEGER NOT NULL,
    node_count INTEGER DEFAULT 0,
    errors TEXT, -- JSON array
    generated INTEGER NOT NULL DEFAULT 0
)
CREATE TABLE name_segment_vocab (
    segment TEXT NOT NULL,
    name TEXT NOT NULL,
    PRIMARY KEY (segment, name)
) WITHOUT ROWID
CREATE TABLE nodes (
    id TEXT PRIMARY KEY,
    kind TEXT NOT NULL,
    name TEXT NOT NULL,
    qualified_name TEXT NOT NULL,
    file_path TEXT NOT NULL,
    language TEXT NOT NULL,
    start_line INTEGER NOT NULL,
    end_line INTEGER NOT NULL,
    start_column INTEGER NOT NULL,
    end_column INTEGER NOT NULL,
    docstring TEXT,
    signature TEXT,
    visibility TEXT,
    is_exported INTEGER DEFAULT 0,
    is_async INTEGER DEFAULT 0,
    is_static INTEGER DEFAULT 0,
    is_abstract INTEGER DEFAULT 0,
    decorators TEXT, -- JSON array
    type_parameters TEXT, -- JSON array
    return_type TEXT, -- normalized return/result type name (e.g. C++ method return, for receiver-type inference)
    updated_at INTEGER NOT NULL
)
CREATE VIRTUAL TABLE nodes_fts USING fts5(
    id,
    name,
    qualified_name,
    docstring,
    signature,
    content='nodes',
    content_rowid='rowid'
)
CREATE TABLE 'nodes_fts_config'(k PRIMARY KEY, v) WITHOUT ROWID
CREATE TABLE 'nodes_fts_data'(id INTEGER PRIMARY KEY, block BLOB)
CREATE TABLE 'nodes_fts_docsize'(id INTEGER PRIMARY KEY, sz BLOB)
CREATE TABLE 'nodes_fts_idx'(segid, term, pgno, PRIMARY KEY(segid, term)) WITHOUT ROWID
CREATE TABLE object_members (
          id INTEGER PRIMARY KEY,
          owner TEXT NOT NULL UNIQUE,
          lines TEXT NOT NULL,
          names TEXT NOT NULL,
          FOREIGN KEY (owner) REFERENCES nodes(id) ON DELETE CASCADE
        )
CREATE VIRTUAL TABLE object_members_fts USING fts5(
            names,
            content='object_members',
            content_rowid='id',
            detail=none,
            columnsize=0
          )
CREATE TABLE 'object_members_fts_config'(k PRIMARY KEY, v) WITHOUT ROWID
CREATE TABLE 'object_members_fts_data'(id INTEGER PRIMARY KEY, block BLOB)
CREATE TABLE 'object_members_fts_idx'(segid, term, pgno, PRIMARY KEY(segid, term)) WITHOUT ROWID
CREATE TABLE project_metadata (
    key TEXT PRIMARY KEY,
    value TEXT NOT NULL,
    updated_at INTEGER NOT NULL
)
CREATE TABLE schema_versions (
    version INTEGER PRIMARY KEY,
    applied_at INTEGER NOT NULL,
    description TEXT
)
CREATE TABLE sqlite_sequence(name,seq)
CREATE TABLE sqlite_stat1(tbl,idx,stat)
CREATE TABLE synthesis_inputs (
    file_path TEXT PRIMARY KEY REFERENCES files(path) ON DELETE CASCADE
)
CREATE TABLE unresolved_refs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    from_node_id TEXT NOT NULL,
    reference_name TEXT NOT NULL,
    reference_kind TEXT NOT NULL,
    line INTEGER NOT NULL,
    col INTEGER NOT NULL,
    candidates TEXT, -- JSON array
    file_path TEXT NOT NULL DEFAULT '',
    language TEXT NOT NULL DEFAULT 'unknown',
    status TEXT NOT NULL DEFAULT 'pending',
    name_tail TEXT NOT NULL DEFAULT '',
    FOREIGN KEY (from_node_id) REFERENCES nodes(id) ON DELETE CASCADE
)
CREATE TRIGGER nodes_ad AFTER DELETE ON nodes BEGIN
    INSERT INTO nodes_fts(nodes_fts, rowid, id, name, qualified_name, docstring, signature)
    VALUES ('delete', OLD.rowid, OLD.id, OLD.name, OLD.qualified_name, OLD.docstring, OLD.signature);
END
CREATE TRIGGER nodes_ai AFTER INSERT ON nodes BEGIN
    INSERT INTO nodes_fts(rowid, id, name, qualified_name, docstring, signature)
    VALUES (NEW.rowid, NEW.id, NEW.name, NEW.qualified_name, NEW.docstring, NEW.signature);
END
CREATE TRIGGER nodes_au AFTER UPDATE ON nodes BEGIN
    INSERT INTO nodes_fts(nodes_fts, rowid, id, name, qualified_name, docstring, signature)
    VALUES ('delete', OLD.rowid, OLD.id, OLD.name, OLD.qualified_name, OLD.docstring, OLD.signature);
    INSERT INTO nodes_fts(rowid, id, name, qualified_name, docstring, signature)
    VALUES (NEW.rowid, NEW.id, NEW.name, NEW.qualified_name, NEW.docstring, NEW.signature);
END
CREATE TRIGGER object_members_ad AFTER DELETE ON object_members BEGIN
            INSERT INTO object_members_fts(object_members_fts, rowid, names) VALUES ('delete', OLD.id, OLD.names);
          END
CREATE TRIGGER object_members_ai AFTER INSERT ON object_members BEGIN
            INSERT INTO object_members_fts(rowid, names) VALUES (NEW.id, NEW.names);
          END
```

<a id="🔚" href="#前言" style="font-size:17px; color:green; font-weight:bold;">我是有底线的➤点我回到首页</a>
