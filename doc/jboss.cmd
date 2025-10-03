# let the console display TRACE logs
/subsystem=logging/console-handler=CONSOLE:write-attribute(name=level, value=TRACE)

# create the logger for our code (with the name org.wildfly.examples corresponding to our package)
/subsystem=logging/logger=id.co.awan:add(level=TRACE)
/subsystem=logging/logger=id.co.awan:remove

# Credential
/subsystem=elytron/credential-store=myCredStore:add(location=mycredstore.cs, relative-to=jboss.server.config.dir, credential-reference={clear-text=StorePassword}, create=true)
/subsystem=elytron/credential-store=myCredStore:add-alias(alias=kspass, secret-value=secret)

/subsystem=elytron/key-store=serverKS:write-attribute(name=credential-reference, value={store=myCredStore, alias=kspass})

