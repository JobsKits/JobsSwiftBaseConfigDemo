//
//  JobsUIKitRealmDemoUser.h
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年11月25日，星期三.
//

#import <Realm/RLMObject.h>

NS_ASSUME_NONNULL_BEGIN

@interface JobsUIKitRealmDemoUser : RLMObject

@property (nonatomic, copy) NSString *identifier;
@property (nonatomic, copy) NSString *name;
@property (nonatomic, assign) NSInteger age;
@property (nonatomic, strong) NSDate *createdAt;

@end

NS_ASSUME_NONNULL_END
