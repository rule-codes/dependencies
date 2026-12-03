#if Time
    public import Dependencies
    import Time
    public import Witnesses

    #if os(Windows)
        import Windows_32_Kernel_Time
    #else
        import ISO_9945_Kernel_Time
    #endif

    extension __DependencyGenerator.Date: Witness.Key {

        public static var liveValue: Self {
            Self { system() }
        }

        public static var testValue: Self {
            .constant(Time.Instant(secondsSinceUnixEpoch: 1_234_567_890))
        }

        private static func system() -> Time.Instant {
            #if os(Windows)
                Windows.`32`.Kernel.Time.realtime()
            #else
                ISO.`9945`.Kernel.Time.realtime()
            #endif
        }
    }
#endif
