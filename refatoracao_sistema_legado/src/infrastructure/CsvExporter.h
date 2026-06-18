#import <Foundation/Foundation.h>

@interface CsvExporter : NSObject
+ (void)exportOrders:(NSArray *)orders toFile:(NSString *)filePath;
@end
