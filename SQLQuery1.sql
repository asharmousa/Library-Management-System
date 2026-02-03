create database LibraryManagementSystem ;
use  LibraryManagementSystem ;

create table Book(
Book_Id int  primary key identity (1,1),
Book_Title varchar(250) not null ,
Book_Author varchar(250) not null,
Book_Catrgory varchar(250) ,
Book_Status varchar(50) not null 
);

create table Student(
Stud_Id varchar(12) primary key,
First_Name varchar(250) not null,
Last_Name varchar(250) not null,
Stud_Email varchar(250) unique not null , 
Stud_Password varchar(100) not null ,
Phone_Number varchar(10),
Profile_Picture varbinary(max), 
Stud_Status varchar(50) not null 
);

create table Admin (
Admin_Id varchar (20) primary key ,
Admin_Name varchar(250) not null , 
Admin_Email varchar(250) unique not null,
Admin_Password varchar(100) not null 
);


create table BorrowRecords(
Borrow_Id int primary key identity (1,1),
Stud_Id varchar(12) not null ,
foreign key (Stud_Id) references Student (Stud_Id), 
Book_Id int not null ,
foreign key (Book_Id) references Book (Book_Id), 
Borrow_Date date not null ,
Due_Date date,
Return_Date date 
);

create table MeetingRoom(
Room_Id int primary key identity (1,1),
Room_Name varchar(50) not null ,
Capacity varchar(50),
Room_Status varchar(50) not null
);

create table RoomReservation(
Reservation_Id int primary key identity (1,1),
Stud_Id varchar(12) not null ,
foreign key (Stud_Id) references Student (Stud_Id), 
Room_Id int,
foreign key (Room_Id) references MeetingRoom (Room_Id), 
Reservation_Date date , 
Reservation_Duration int ,
Start_Time time not null ,
End_time as dateadd( hour , 2 , Start_Time ),
Reservation_Status varchar(50) not null
);

create table BlackList(
BlackList_id int primary key identity (1,1) , 
Stud_Id varchar(12) not null ,
foreign key (Stud_Id) references Student (Stud_Id), 
BlackList_Status varchar(50) not null,
Added_Date date ,
Lifted_Date date
);

create table Feedback(
Feedback_Id int primary key identity (1,1) ,
Stud_Id varchar(12) not null ,
foreign key (Stud_Id) references Student (Stud_Id), 
Message varchar(1500),
Feedback_Type varchar(50),
Rating int check (Rating between 1 and 5) , 
Submitted_Date date 
);

