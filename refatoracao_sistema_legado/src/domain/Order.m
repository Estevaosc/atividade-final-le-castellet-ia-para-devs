#import "Order.h"

@implementation Order
- (instancetype)initWithDictionary:(NSDictionary *)dict {
    self = [super init];
    if (self) {
        _orderId = dict[@"id"];
        _customer = dict[@"customer"];
        _items = dict[@"items"];
        _isVip = [dict[@"vip"] boolValue];
        _shippingCost = 45.0; 
    }
    return self;
}

- (double)baseTotal {
    double total = 0;
    for (NSDictionary *item in self.items) {
        total += [item[@"price"] doubleValue];
    }
    return total;
}
@end
