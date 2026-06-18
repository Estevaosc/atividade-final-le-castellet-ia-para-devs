#import <Foundation/Foundation.h>

@interface ApprovalPolicy : NSObject
+ (NSString *)evaluateStatusForTotal:(double)total;
@end
