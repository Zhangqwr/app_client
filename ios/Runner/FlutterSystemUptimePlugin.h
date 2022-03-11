//
//  FlutterSystemUptimePlugin.h
//  Runner
//
//  Created by GeKunPeng on 2022/3/10.
//

#import <Foundation/Foundation.h>

#ifndef FlutterSystemUptimePlugin_h
#define FlutterSystemUptimePlugin_h

#import <Flutter/Flutter.h>

NS_ASSUME_NONNULL_BEGIN

@interface FlutterSystemUptimePlugin : NSObject<FlutterPlugin>
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar flutterViewController:(FlutterViewController*) controller;
- (instancetype)newInstance:(NSObject<FlutterPluginRegistrar>*)registrar flutterViewController:(FlutterViewController*) controller;
@end

NS_ASSUME_NONNULL_END
#endif /* GeneratedPluginRegistrant_h */
