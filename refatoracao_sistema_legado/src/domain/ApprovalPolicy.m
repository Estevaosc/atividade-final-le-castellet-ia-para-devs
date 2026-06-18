#import "ApprovalPolicy.h"

@implementation ApprovalPolicy
+ (NSString *)evaluateStatusForTotal:(double)total {
    return total > 500.0 ? @"APROVAR" : @"REVISAR";
}
@end
