//
//  FlutterSystemUptimePlugin.m
//  Runner
//
//  Created by GeKunPeng on 2022/3/10.
//

#import <Foundation/Foundation.h>
#import "FlutterSystemUptimePlugin.h"

@interface FlutterSystemUptimePlugin () {
    NSObject<FlutterPluginRegistrar> *_registrar;
    FlutterViewController *_controller;
}
@end

static NSString* const CHANNEL_NAME = @"flutter_ios_system_uptime";
static NSString* const METHOD_CHANGE_ORIENTATION = @"get_time";

@implementation FlutterSystemUptimePlugin
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
    FlutterMethodChannel* channel = [FlutterMethodChannel
                                     methodChannelWithName:CHANNEL_NAME
                                     binaryMessenger:[registrar messenger]];
    FlutterSystemUptimePlugin* instance = [[FlutterSystemUptimePlugin alloc] newInstance:registrar flutterViewController:nil];
    [registrar addMethodCallDelegate:instance channel:channel];
}

+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar flutterViewController:(FlutterViewController*) controller {
    FlutterMethodChannel* channel = [FlutterMethodChannel
                                     methodChannelWithName:CHANNEL_NAME
                                     binaryMessenger:[registrar messenger]];
    FlutterSystemUptimePlugin* instance = [[FlutterSystemUptimePlugin alloc] newInstance:registrar flutterViewController:controller];
    [registrar addMethodCallDelegate:instance channel:channel];
}

- (instancetype)newInstance:(NSObject<FlutterPluginRegistrar>*)registrar flutterViewController:(FlutterViewController*) controller{
    _registrar = registrar;
    _controller = controller;
    return self;
}

- (void)handleMethodCall:(FlutterMethodCall*)call result:(FlutterResult)result {
    if ([METHOD_CHANGE_ORIENTATION isEqualToString:call.method]) {
        
        result(@([self getSystemUptime]));
    } else {
        result(FlutterMethodNotImplemented);
    }
}


/// 获取系统开机时长（单位：s）
- (long)getSystemUptime {
    struct timespec ts;
    if (@available(iOS 10.0, *)) {
        clock_gettime(CLOCK_MONOTONIC, &ts);
    }
    return ts.tv_sec;
}
@end

