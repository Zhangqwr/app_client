//
//  FlutterIOSDevicePlugin.h
//  Runner
//
//  Created by GeKunPeng on 2022/2/14.
//

#import <Foundation/Foundation.h>


#ifndef FlutterIOSDevicePlugin_h
#define FlutterIOSDevicePlugin_h

#import <Flutter/Flutter.h>

NS_ASSUME_NONNULL_BEGIN

@interface FlutterIOSDevicePlugin : NSObject<FlutterPlugin>
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar flutterViewController:(FlutterViewController*) controller;
- (instancetype)newInstance:(NSObject<FlutterPluginRegistrar>*)registrar flutterViewController:(FlutterViewController*) controller;
@end

NS_ASSUME_NONNULL_END
#endif /* GeneratedPluginRegistrant_h */

