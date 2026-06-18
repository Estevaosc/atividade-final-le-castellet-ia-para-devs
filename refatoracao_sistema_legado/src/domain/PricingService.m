#import "PricingService.h"

@implementation PricingService
- (double)calculateTotalForOrder:(Order *)order {
    double total = [order baseTotal];
    
    if (order.isVip) {
        total = total * 0.9;
    }
    
    if (order.isVip && total > 300.0) {
        order.shippingCost = 0.0;
    }
    
    return total + order.shippingCost;
}
@end
