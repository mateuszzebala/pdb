#!/bin/bash
SQLCMDPASSWORD="$MSSQL_SA_PASSWORD" /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -C -b -l 3 -d PBD \
    -Q "SET NOCOUNT ON; SELECT TOP 1 OrderID FROM dbo.Orders" >/dev/null 2>&1
