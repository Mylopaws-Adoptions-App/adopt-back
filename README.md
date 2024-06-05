# Setting Up the Codebase and Database Locally

  

## Step 1: Clone the Repository

  

Clone the repository into a folder using the following command:

  

```bash

git  clone  https://github.com/Mylopaws-Adoptions-App/adopt-back.git

```

  

## Step 2: Install PostgreSQL

  

Download PostgreSQL onto your local machine. This will be used as the database for your application.

  

## Step 3: Set Up PostgreSQL

  

Start the PostgreSQL server. If you are on Linux, use the following command to set a password for the database user postgres:

  
  

```bash

sudo  -u  postgres  psql
postgres=# \\password postgres
Enter  new  password:  <new-password\>
postgres=# \\q

```

## Step 4: Configure Database Settings

  

Set the password for the database user postgres in the SETTINGS.py file under the DATABASES object.

  

## Step 5: Run the Django Server

  

Run the Django server using the following command:

  

```bash
python  manage.py  runserver
```

  

## Step 6: Apply Initial Migrations

  

If all is well, you will see that you have unapplied migrations. Exit the server using Ctrl-C and then apply the initial migrations using the following commands:

  

```bash
python  manage.py  makemigrations
python  manage.py  migrate
```  

## Step 7: Migrate Models for Each App

  

Migrate the models for each app by using the following command:

```bash
python  manage.py  makemigrations  <app\_name\>
python  manage.py  migrate
```

  

## Step 8: Migrate the User App

 
Migrate the user app first before migrating from other apps using the following commands:

  

``` bash
python  manage.py  makemigrations  user
python  manage.py  migrate
```

## Step 9: Complete Setup
After completing these steps, you will be ready to start your application and work on it.