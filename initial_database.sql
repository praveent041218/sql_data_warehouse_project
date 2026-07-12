 /*
 ====================================================
 creating Database and schemas
 ====================================================
 script purpose:

 This script creates a new database named 'DataWarehouse' after checking if it already exists.
 If the database exists, it is dropped and recreated. Additionally, this script consists of three
 schemas namely, 'bronze', 'silver' and 'gold'.

 Warning:
 
 Running this script will delete all the previous data stored in the Database - 'DataWarehouse'.
 Please proceed with caution and ensure you have proper backups before running this script.
 */

use master;
Go

-- Checking if any Database 'DataWarehouse' exists already and dropping if it exists

If exists (select 1 from sys.databases where name = 'DataWarehouse')
Begin
	Alter database DataWarehouse set single_user with rollback immediate;
	Drop database Datawarehouse;
End;
Go

-- create database 'DataWarehouse'

create database DataWarehouse;
Go

use DataWarehouse;
Go

-- create schemas
create schema bronze;
go

create schema silver;
go

create schema gold;
go
