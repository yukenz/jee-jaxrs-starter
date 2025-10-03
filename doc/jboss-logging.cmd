# Set Console Trace
/subsystem=logging/console-handler=CONSOLE:write-attribute(name=level, value=TRACE)
/subsystem=logging/console-handler=CONSOLE:read-resource()

# Register Class Logger
/subsystem=logging/logger=org.springframework:add(handlers=[SPRING-FILE],level=INFO,use-parent-handlers=false)
/subsystem=logging/logger=org.springframework:read-resource()

# Add Periodic Log Handler
/subsystem=logging/periodic-rotating-file-handler=SPRING-FILE:add(append=true,autoflush=true,enabled=true,formatter="%d{HH:mm:ss,SSS} %-5p [%c] (%t) %s%e%n",level=info,suffix=".yyyy-MM-dd",file={path=spring.log,relative-to=jboss.server.log.dir})