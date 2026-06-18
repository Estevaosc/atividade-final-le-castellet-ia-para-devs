#import <Foundation/Foundation.h>
#import "Order.h"

@interface PricingService : NSObject
- (double)calculateTotalForOrder:(Order *)order;
@end
