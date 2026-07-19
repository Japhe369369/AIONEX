#import <Cocoa/Cocoa.h>

@interface AppDelegate : NSObject <NSApplicationDelegate>
@property (strong, nonatomic) NSWindow* window;
@end

@implementation AppDelegate

- (void)applicationDidFinishLaunching:(NSNotification*)notification {
    NSRect frame = NSMakeRect(0, 0, 800, 600);
    NSWindow* window = [[NSWindow alloc] initWithContentRect:frame
                                                   styleMask:NSWindowStyleMaskTitled | 
                                                             NSWindowStyleMaskClosable | 
                                                             NSWindowStyleMaskMiniaturizable | 
                                                             NSWindowStyleMaskResizable
                                                     backing:NSBackingStoreBuffered
                                                       defer:NO];
    
    [window setTitle:@"AIONEX Desktop"];
    [window center];
    [window makeKeyAndOrderFront:window];
    
    NSTextField* label = [[NSTextField alloc] initWithFrame:NSMakeRect(0, 0, 400, 50)];
    [label setStringValue:@"Welcome to AIONEX Desktop"];
    [label setEditable:NO];
    [label setBordered:NO];
    [label setBackgroundColor:[NSColor clearColor]];
    [label setFont:[NSFont systemFontOfSize:24]];
    [label setAlignment:NSTextAlignmentCenter];
    
    [window.contentView addSubview:label];
    [label setTranslatesAutoresizingMaskIntoConstraints:NO];
    [NSLayoutConstraint activateConstraints:@[
        [label.centerXAnchor constraintEqualToAnchor:window.contentView.centerXAnchor],
        [label.centerYAnchor constraintEqualToAnchor:window.contentView.centerYAnchor],
    ]];
    
    self.window = window;
}

@end

int main(int argc, char* argv[]) {
    @autoreleasepool {
        NSApplication* app = [NSApplication sharedApplication];
        AppDelegate* delegate = [[AppDelegate alloc] init];
        [app setDelegate:delegate];
        [app run];
    }
    return 0;
}
