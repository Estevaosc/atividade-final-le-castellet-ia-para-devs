#import "CsvExporter.h"
#import "../domain/Order.h"

@implementation CsvExporter
+ (void)exportOrders:(NSArray *)orders toFile:(NSString *)filePath {
    NSMutableString *csv = [NSMutableString stringWithString:@"id,cliente\n"];
    for (Order *o in orders) {
        [csv appendFormat:@"%@,%@\n", o.orderId, o.customer];
    }
    
    [csv writeToFile:filePath atomically:YES encoding:NSUTF8StringEncoding error:nil];
}
@end
