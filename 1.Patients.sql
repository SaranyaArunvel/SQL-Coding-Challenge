-- To Create Database Hospital_DB
Create DATABASE Hospital_DB;
--  To Create Patients Table
use Hospital_DB;
Create Table Patients(
   Patient_ID INT,
   Patient_Name VARCHAR(50),
   Age INT,
   Gender Enum('M','F','T'),
   Admission Date
   );
   -- To add DoctorAssigned column to Patient table
   use Hospital_DB;
   Alter Table Patients Add DoctorAssigned varchar(50);
   --  To Modify the column PatientName to varchar 50 to 100
   Alter Table Patients modify Patient_Name VARCHAR(100);
   --  To Rename Table Patients to Patient_Info
   Rename Table Patients to Patient_Info;
   
   
  
   
   
   
   
