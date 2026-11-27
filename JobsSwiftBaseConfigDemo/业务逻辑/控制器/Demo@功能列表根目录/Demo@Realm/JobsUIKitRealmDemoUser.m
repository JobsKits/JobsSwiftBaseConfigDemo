//
//  JobsUIKitRealmDemoUser.m
//  JobsSwiftBaseConfigDemo
//
//  Created by Jobs on 2026年11月25日，星期三.
//

#import "JobsUIKitRealmDemoUser.h"

@implementation JobsUIKitRealmDemoUser

+ (NSString *)primaryKey {
    return @"identifier";
}

+ (NSArray<NSString *> *)requiredProperties {
    return @[@"identifier", @"name", @"createdAt"];
}

@end
