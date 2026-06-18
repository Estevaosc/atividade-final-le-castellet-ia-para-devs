#import <Foundation/Foundation.h>
#import "src/application/OrderProcessor.h"
#import "src/tests/OrderTests.h"

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        OrderTests *tests = [OrderTests new];
        [tests runAllTests];
        
        NSLog(@"\n--- EXECUTANDO FLUXO PRINCIPAL DA APLICAÇÃO ---");
        NSArray *orders = @[
            @{@"id":@"1",@"customer":@"Ana",@"items":@[@{@"name":@"Mouse",@"price":@50}, @{@"name":@"Teclado",@"price":@100}],@"vip":@YES},
            @{@"id":@"2",@"customer":@"Bruno",@"items":@[@{@"name":@"Monitor",@"price":@900}],@"vip":@NO},
            @{@"id":@"3",@"customer":@"Carlos",@"items":@[@{@"name":@"Cadeira",@"price":@400}],@"vip":@YES}
        ];
        
        OrderProcessor *p = [OrderProcessor new];
        [p processRawOrders:orders];
    }
    return 0;
}
