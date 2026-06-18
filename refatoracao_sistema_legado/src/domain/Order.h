#import <Foundation/Foundation.h>

@interface Order : NSObject
@property (nonatomic, strong) NSString *orderId;
@property (nonatomic, strong) NSString *customer;
@property (nonatomic, strong) NSArray *items;
@property (nonatomic, assign) BOOL isVip;
@property (nonatomic, assign) double shippingCost;

- (instancetype)initWithDictionary:(NSDictionary *)dict;
- (double)baseTotal;
@end
