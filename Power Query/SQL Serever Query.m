( sql as text, server as text, database as text ) as table =>
    Sql.Database(server, database, [Query=sql])