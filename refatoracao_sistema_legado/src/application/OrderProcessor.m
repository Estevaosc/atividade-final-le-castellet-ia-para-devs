#import "OrderProcessor.h"
#import "../domain/Order.h"
#import "../domain/PricingService.h"
#import "../domain/ApprovalPolicy.h"
#import "../infrastructure/CsvExporter.h"

@implementation OrderProcessor
- (void)processRawOrders:(NSArray *)rawOrders {
    PricingService *pricing = [PricingService new];
    NSMutableArray *domainOrders = [NSMutableArray new];
    
    for (NSDictionary *dict in rawOrders) {
        Order *order = [[Order alloc] initWithDictionary:dict];
        [domainOrders addObject:order];
        
        double finalTotal = [pricing calculateTotalForOrder:order];
        NSString *status = [ApprovalPolicy evaluateStatusForTotal:finalTotal];
        
        NSString *line = [NSString stringWithFormat:@"Pedido:%@ Cliente:%@ Total:%.2f Status:%@ (Frete: %.2f)",
                          order.orderId, order.customer, finalTotal, status, order.shippingCost];
        NSLog(@"%@", line);
    }
    
    [CsvExporter exportOrders:domainOrders toFile:@"saida.csv"];
}
@end
