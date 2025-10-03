# Create CS
/subsystem=elytron/credential-store=databaseCS:add(\
location=stores/databaseCS.cs,\
relative-to=jboss.home.dir,\
credential-reference={clear-text=JustGGWP123},\
create=true,\
)

/subsystem=elytron/credential-store=keystoreCS:add(\
location=stores/keystoreCS.cs,\
relative-to=jboss.home.dir,\
credential-reference={clear-text=JustGGWP123},\
create=true,\
)

# Add Entry
/subsystem=elytron/credential-store=databaseCS:add-alias(alias=dbpass, secret-value="passdb")
/subsystem=elytron/credential-store=databaseCS:remove-alias(alias=dbpass)
/subsystem=elytron/credential-store=keystoreCS:read-aliases()
/subsystem=elytron/credential-store=keystoreCS:add-alias(alias=kspass, secret-value="Just4Dr3am")
/subsystem=elytron/credential-store=keystoreCS:add-alias(alias=ksjwtpass, secret-value="Just4N00b")
/subsystem=elytron/credential-store=keystoreCS:add-alias(alias=sslpass, secret-value="SslN00b123")

# Link to entry
/subsystem=elytron/key-store=serverKS:write-attribute(name=credential-reference, value={store=myCredStore, alias=kspass})
