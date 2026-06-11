from tabulate import tabulate
import mysql.connector
import os

#Connect to mysql database
mydb = mysql.connector.connect(
    host = "localhost",
    user = "root",
    password = os.environ.get("DB_password",""), 
    database = "sports_day_registration_and_management_system",
    buffered = True
)
mycursor = mydb.cursor()

#Function for selecting the identity(Teacher or Student)
def IdentitySelection():
    print("\nIdentity selection:\n1. Teacher\n2. Student")
    identity = input("Please choose your identity: ")
    while identity != "1" and identity != "2":
        print("Invalid input")
        identity = IdentitySelection()
    return identity 

#Function for login
def Login(identity):
    if identity == "1":
        sqlLogin = "SELECT TPASSWORD FROM TEACHER_LOGIN WHERE TID = %s"   
        sqlWelcome = "SELECT TNAME FROM TEACHER_LOGIN, TEACHER_INFO " \
                     "WHERE TEACHER_LOGIN.TID = TEACHER_INFO.TID AND TEACHER_LOGIN.TID = %s"
        ID = input("Teacher ID:")
    elif identity == "2":
        sqlLogin = "SELECT SPASSWORD FROM STUDENT_LOGIN WHERE SID = %s"
        sqlWelcome = "SELECT SNAME FROM STUDENT_LOGIN, STUDENT_INFO WHERE " \
                     "STUDENT_LOGIN.SID = STUDENT_INFO.SID AND STUDENT_LOGIN.SID = %s"
        ID = input("Student ID:")
    
    passwordInput = input("Password:")
    mycursor.execute(sqlLogin, (ID, ))
    passwordDB = mycursor.fetchone()

    if passwordDB != None:  #Check if the ID input can be found in the database
        passwordDB = "".join(passwordDB)

    if passwordInput == passwordDB:
        mycursor.execute(sqlWelcome, (ID, ))
        Name = "".join(mycursor.fetchone())
        print("Welcome {}!\n".format(Name))
    else:
        print("Wrong ID or password, please try again\n")
        ID = Login(identity)
    return ID

def Decision(op): 
    if op == "Y":
        return True
    elif op =="N":
        return False
    else:
        print("Invalid input")
        return False

def ViewEnrolledEvent(ID):
    print("\n --- Enrolled events --- ")
    mycursor.execute("SELECT ENAME, ENROLLMENT_LIST.EID FROM ENROLLMENT_LIST, EVENT_LIST WHERE ENROLLMENT_LIST.EID = EVENT_LIST.EID AND SID = %s", (ID,))
    result = mycursor.fetchall()
    print(tabulate(result, headers=["Event Name", "Event ID"], tablefmt='psql'))

#Delete enrolled event
def EnrollmentCancellation(ID):
    print("\n --- Enrollment Cancellation --- ")
    ViewEnrolledEvent(ID) #Display the list of enrolled event
    mycursor.execute("SELECT EID FROM ENROLLMENT_LIST WHERE SID = %s",(ID,)) #Extract the list of enrolled event from database
    print(mycursor.fetchall())
    result = [row[0] for row in mycursor.fetchall()]
    print(result)
    EventID = str(input("Please enter the event ID you want to cancel (e.g. E01) (or 'exit' to quit):")).upper() #Ask student to input the event ID that needed to cancel the enrollment
    if EventID == 'EXIT':
        return
    if EventID not in result: #Check if the inputted event ID is being enrolled by the student
        print("Invalid input\n")
        return
    
    # --- Handle Relay Event (E08) ---
    elif EventID == "E08":
        if RelayEnrollmentCancellation(ID) == False:
            print(f"\n Enrollment of {EventID} failed to cancel")
            return
        print("\nEnrolled events:")
        ViewEnrolledEvent(ID) #Display the new list of enrolled event

    # --- Handle Individual Events ---
    else:
        mycursor.execute("DELETE FROM ENROLLMENT_LIST WHERE EID = %s AND SID = %s", (EventID, ID)) #Delete the record from database
        mydb.commit()
        print(f"Enrollment of {EventID} cancelled successfully")
        print("\nEnrolled events:")
        ViewEnrolledEvent(ID) #Display the new list of enrolled event

def RelayEnrollmentCancellation(ID):
    op = str(input("The enrollment of relay of your whole team will be canceled, are you sure you are going to cancel it? (Y/N)")).upper()
    if Decision(op) == False:
        return False
    mycursor.execute("SELECT SID FROM RELAY_ENROLLED_LIST WHERE TCODE = (SELECT TCODE FROM RELAY_ENROLLED_LIST WHERE SID = %s)", (ID,))
    teammateSidList = [row[0] for row in mycursor.fetchall()]
    for a in range(0,4): #Delete enrollment data of teammates from the database
        mycursor.execute("DELETE FROM RELAY_ENROLLED_LIST WHERE SID=%s",(teammateSidList[a],))
        mycursor.execute("DELETE FROM ENROLLMENT_LIST WHERE SID=%s AND EID=%s",(teammateSidList[a], "E08"))
        mydb.commit()
    print("Enrollment of E08 cancelled successfully")
    print("Please inform your teammate about it")

def EventIdEnterAndValidation(ID):
    EventID = str(input("Please enter the event ID you want to enroll (e.g. E01) (or 'exit' to quit):")).upper()
    if EventID == 'EXIT':
            return -1, False
    mycursor.execute("SELECT EID FROM EVENT_LIST")
    EventIDList = [row[0] for row in mycursor.fetchall()]
    if EventID not in EventIDList: #Check if the event ID inputed is valid
        print("Invalid input\n")
        return -1, False
    mycursor.execute("SELECT EID FROM ENROLLMENT_LIST WHERE SID= %s AND EID = %s", (ID, EventID)) #Extract the list of student's enrolled event
    CheckRepeatEnrollment = mycursor.fetchone()
    if CheckRepeatEnrollment != None: #Check if the event ID inputed is already enrolled
        print("You have already enrolled this event, you cannot re-enroll for this")
        op = str(input("Do you want to enroll for another event? (Y/N)")).upper()
        if Decision(op):
            return EventIdEnterAndValidation(ID)
        else:
            return -1, False
    return EventID, True

def EventList():
    mycursor.execute("SELECT * FROM EVENT_LIST")
    result = mycursor.fetchall()
    print(tabulate(result, headers=["Event ID", "Event Name", "Catagory"], tablefmt='psql')) #Display the list of event that is avalible for enrolling
    
#Enrollment of events
def Enrollment(ID):
    print("\n --- Enrollment --- ")
    print("\nReminder: Each student can only enroll at most 2 track events and 2 field events")
    EventList()
    flag = True
    while flag == True:
        EventID, flag = EventIdEnterAndValidation(ID) #Ask student to enter the event ID that they want to enroll and validate the input
        if EventID == -1 and flag == False:
            break
        mycursor.execute("SELECT CAT FROM EVENT_LIST WHERE EID = %s", (EventID,))
        catagory = "".join(mycursor.fetchone()) #Check the catagory of the event that the student wants to enroll
        mycursor.execute("SELECT COUNT(*) FROM ENROLLMENT_LIST AS EN, EVENT_LIST AS EV " \
                         "WHERE EN.EID = EV.EID AND SID = %s AND CAT = %s", (ID, catagory))
        num = int("".join(map(str, mycursor.fetchone()))) #Check how many event with the same catagory is being enrolled
        if num == 2: #Restrict student from enrolling more than 2 event in the same catagory
            print(f"You have already enrolled 2 {catagory} event")
            print(f"Do you want to delete one of the previous enrolled {catagory} event? (Y/N)", end="")
            op = str(input()).upper()
            if Decision(op):
                EnrollmentCancellation(ID)
                continue
            else:
                print("Enrollment failed")
                flag = False
                break

        # --- Handle Relay Event (E08) ---
        if EventID == "E08":
            if RelayEnrollment(ID) == False:
                print("Enrollment failed")
                flag = False
                break
        
        # --- Handle Individual Events ---
        else:
            mycursor.execute("INSERT INTO ENROLLMENT_LIST VALUES (%s, %s)",(ID, EventID)) #Insert a new record to the database to enroll the event
            mydb.commit()
            print("Enrollment success\n")
        op = str(input("Do you want to enroll another event?(Y/N)")).upper()
        if Decision(op):
            continue
        else:
            flag = False
            return

def RelayEnrollment(ID):
    teammateNo = 0
    teammate = [0,0,0]
    mycursor.execute("SELECT DISTINCT MAX(TCODE) FROM RELAY_ENROLLED_LIST")
    try: #Assigning teamcode for each team
        teamCode = "".join(mycursor.fetchone())
        if teamCode[2] != "9":
            teamCode_list = list(teamCode)
            temp = int(teamCode_list[2])
            teamCode_list[2] = str(temp + 1)
            teamCode = "".join(teamCode_list)
        else:
            teamCode_list = list(teamCode)
            temp = int(teamCode_list[1])
            teamCode_list[1] = str(temp+1)
            teamCode_list[2] = "0"
            teamCode = "".join(teamCode_list)
    except:
        teamCode = "T01"

    mycursor.execute("SELECT SID FROM STUDENT_INFO")
    SidList = [row[0] for row in mycursor.fetchall()]
    mycursor.execute("SELECT SID FROM RELAY_ENROLLED_LIST")
    EnrolledSid = [row[0] for row in mycursor.fetchall()]

    while teammateNo < 3:
        print("Please enter the student ID of your teammate", teammateNo+1,":",end="")
        teammate[teammateNo] = str(input())
        if teammate[teammateNo] not in SidList: #Check if the student ID entered is valid
            print("Student ID does not exsit\n")
            op = str(input("Do you still want to enroll for 4*100 Relay?(Y/N)")).upper()
            if Decision(op):
                continue
            else:
                return False
        mycursor.execute("SELECT COUNT(*) FROM ENROLLMENT_LIST AS EN, EVENT_LIST AS EV WHERE EN.EID = EV.EID AND SID = %s AND CAT = %s", (teammate[teammateNo], "Track"))
        num = int("".join(map(str, mycursor.fetchone())))
        if teammate[teammateNo] in EnrolledSid: #Check if the student ID entered has joined relay with other team
            print("This student has already enrolled 4*100 with other team\n")
            op = str(input("Do you still want to enroll for 4*100 Relay?(Y/N)")).upper()
            if Decision(op):
                continue
            else:
                return False
        elif num == 2: #Check if the student ID entered has enrolled in 2 track event
            print("This student has already enrolled 2 track event\n")
            op = str(input("Do you still want to enroll for 4*100 Relay?(Y/N)")).upper()
            if Decision(op):
                continue
            else:
                return False
        elif teammate[teammateNo] == ID: #Check if it is the student's student ID
            print("Please do not enter your student ID\n")
        elif teammate.count(teammate[teammateNo]) > 1: #Check if this student ID has been entered
            print("You have already entered this student ID, please enter the other one\n") 
        else:
            teammateNo += 1

    mycursor.execute("INSERT INTO ENROLLMENT_LIST VALUES (%s,%s)",(ID, "E08")) #Insert data to database for enrollment
    mydb.commit()
    mycursor.execute("INSERT INTO RELAY_ENROLLED_LIST VALUES(%s, %s)", (teamCode, ID))
    mydb.commit()

    for teammateNo in range(0,3):  #Insert the enrollment data of teammates to database for enrollment
        mycursor.execute("INSERT INTO ENROLLMENT_LIST VALUES(%s, %s)", (teammate[teammateNo], "E08"))
        mydb.commit()
        mycursor.execute("INSERT INTO RELAY_ENROLLED_LIST VALUES(%s, %s)", (teamCode, teammate[teammateNo] ))
        mydb.commit()
    
    print("\nEnrollment success, the following is the information of your team") #Display the information of the team
    mycursor.execute("SELECT TCODE, SNAME, RELAY_ENROLLED_LIST.SID FROM STUDENT_INFO, RELAY_ENROLLED_LIST WHERE RELAY_ENROLLED_LIST.SID = STUDENT_INFO.SID AND RELAY_ENROLLED_LIST.TCODE=%s", (teamCode,))
    result = mycursor.fetchall()
    print(tabulate(result, headers=["Team Code", "Student Name", "Student ID"], tablefmt='psql'))
    
    return True

def ViewParticipants():
    print("\n --- View Participants for each events ---")
    EventList()
    flag = True
    while flag == True:
        EventID = str(input("Please enter the event ID that you want to view the list of participant (or 'exit' to quit):")).upper()
        if EventID == 'EXIT':
            break

        mycursor.execute("SELECT EID FROM EVENT_LIST")
        EventIDList = [row[0] for row in mycursor.fetchall()]
        if EventID not in EventIDList: #Check if the event ID inputed is valid
            print("Invalid input\n")
            continue
        
        # --- Handle Relay Event (E08) ---
        if EventID == "E08": 
            mycursor.execute("SELECT R.TCODE, R.SID, S.SNAME, S.SEX FROM STUDENT_INFO AS S, RELAY_ENROLLED_LIST AS R " \
                             "WHERE S.SID = R.SID ORDER BY TCODE")
            result = mycursor.fetchall()
            print(tabulate(result, headers=["Team Code", "Student ID", "Student Name", "Gender"], tablefmt='psql')) #Display participants list
        
        # --- Handle Individual Events ---
        else:
            Grade = str(input("Please enter the grade of participant(A/B/C): ")).upper()
            Sex = str(input("Please enter the gender of participants(F/M): ")).upper()
            if not ((Grade in ["A", "B", "C"]) and (Sex in ["F", "M"])): #Check if the grade and sex inputed is valid
                print("Invalid Grade or Sex.")
                continue

            mycursor.execute("SELECT E.EID, E.SID, S.SNAME, S.GRADE, S.SEX FROM STUDENT_INFO AS S, ENROLLMENT_LIST AS E " \
                             "WHERE E.SID = S.SID AND S.GRADE = %s AND S.SEX = %s AND E.EID = %s",(Grade, Sex, EventID))
            result = mycursor.fetchall()
            print(tabulate(result, headers=["Event ID", "Student ID", "Student Name", "Grade", "Gender"], tablefmt='psql')) #Display participants list
        op = str(input("\nDo you want to view the participant list for another event? (Y/N)")).upper()
        if Decision(op):
            continue
        else:
            return

def DisableEnableStudentEnrollmentFunction():
    mycursor.execute("SELECT * FROM STUDENTS_ENROLLMENT_FUNCTION_STATE") #Fetch the state from database
    state = "".join(map(str, mycursor.fetchone()))
    if state == "1":
        print("Current state: Enable")
        op = str(input("Do you want to disable enrollment function? " \
        "Student will not be able to amend their enrollment once you disable it. (Y/N)")).upper()
        if Decision(op):
            mycursor.execute("UPDATE STUDENTS_ENROLLMENT_FUNCTION_STATE SET STATE = FALSE") #Change the state from enable to disable
            mydb.commit()
            print("Current state: Disable")
        else:
            return state
    elif state == "0":
        print("Current state: Disable")
        op = str(input("Do you want to enable enrollment? " \
        "Student will be able to amend their enrollment once you enable it. (Y/N)")).upper()
        if Decision(op):
            mycursor.execute("UPDATE STUDENTS_ENROLLMENT_FUNCTION_STATE SET STATE = TRUE") #Change the state from disable to enable
            mydb.commit()
            print("Current state: Enable")
        else:
            return state

def EventsResultInput():
    print("\n--- Event Result Input ---")
        
    EventList()

    while True:
        EventID = str(input("\nEnter Event ID to input results (or 'exit' to quit): ")).upper()
        if EventID == 'EXIT':
            break

        mycursor.execute("SELECT EID FROM EVENT_LIST WHERE EID = %s", (EventID,))
        if mycursor.fetchone() is None:
            print("Error: Invalid Event ID.")
            continue

        
        # --- Handle Relay Event (E08) ---
        if EventID == "E08":
            mycursor.execute("SELECT EID FROM EVENT_RESULTS WHERE EID = %s", (EventID,))
            if mycursor.fetchone() is not None:
                op = str(input(f"Results for {EventID} already exist. Overwrite? (Y/N): ")).upper()
                if Decision(op):
                    mycursor.execute("DELETE FROM EVENT_RESULTS WHERE EID = %s", (EventID,))
                    mydb.commit()
                    print(f"Existing results for {EventID} cleared.")
                else:
                    return

            mycursor.execute("SELECT DISTINCT TCODE FROM RELAY_ENROLLED_LIST ORDER BY TCODE")
            teams = mycursor.fetchall()
            if not teams:
                print("No teams are enrolled in this event.")
                continue

            print(f"\n--- Entering Results for Relay Event: {EventID} ---")
            print("Enter the time in seconds (e.g., 45.8). Leave blank to skip a team.")
            for team in teams:
                print(team)
                tcode = team[0]
                while True:
                    result_str = input(f"  Enter result for Team {tcode}: ")
                    if not result_str:
                        print(f"  Skipped Team {tcode}.")
                        break
                    try:
                        result_val = float(result_str)
                        mycursor.execute(
                            "INSERT INTO EVENT_RESULTS (EID, TCODE, RESULT_VALUE) VALUES (%s, %s, %s)",
                            (EventID, tcode, result_val)
                        )
                        mydb.commit()
                        print(f"  Result for Team {tcode} saved.")
                        break
                    except ValueError:
                        print("  Invalid input. Please enter a number.")
        
        # --- Handle Individual Events ---
        else:
            Grade = str(input("Enter participant grade (A/B/C): ")).upper()
            Sex = str(input("Enter participant gender (F/M): ")).upper()

            if not ((Grade in ["A", "B", "C"]) and (Sex in ["F", "M"])):
                print("Invalid Grade or Sex.")
                continue

            mycursor.execute("SELECT E.SID, S.SID FROM EVENT_RESULTS AS E, STUDENT_INFO AS S " \
            "WHERE E.SID = S.SID AND EID = %s AND GRADE = %s AND SEX =%s", (EventID, Grade, Sex))
            if mycursor.fetchone() is not None:
                op = str(input(f"Results for {EventID}, {Grade}, {Sex} already exist. Overwrite? (Y/N): ")).upper()
                if Decision(op):
                    mycursor.execute("DELETE FROM EVENT_RESULTS " \
                    "WHERE EID = %s AND SID IN (SELECT SID FROM STUDENT_INFO WHERE GRADE = %s AND SEX = %s)", 
                    (EventID, Grade, Sex))
                    mydb.commit()
                    print(f"Existing results for {EventID}, {Grade}, {Sex} cleared.")
                else:
                    return

            sql = """
                SELECT E.SID, S.SNAME FROM ENROLLMENT_LIST E
                JOIN STUDENT_INFO S ON E.SID = S.SID
                WHERE E.EID = %s AND S.GRADE = %s AND S.SEX = %s
                ORDER BY S.SID
            """
            mycursor.execute(sql, (EventID, Grade, Sex))
            participants = mycursor.fetchall()

            if not participants:
                print(f"No participants found for {EventID}, Grade {Grade}, Sex {Sex}.")
                continue

            print(f"\n--- Entering Results for {EventID} / Grade {Grade} / Sex {Sex} ---")
            print("Enter result (e.g., 11.2 for time, 5.8 for distance). Leave blank to skip.")
            for participant in participants:
                sid, sname = participant
                while True:
                    result_str = input(f"  Enter result for {sname} ({sid}): ")
                    if not result_str:
                        print(f"  Skipped {sname}.")
                        break
                    try:
                        result_val = float(result_str)
                        mycursor.execute(
                            "INSERT INTO EVENT_RESULTS (EID, SID, RESULT_VALUE) VALUES (%s, %s, %s)",
                            (EventID, sid, result_val)
                        )
                        mydb.commit()
                        print(f"  Result for {sname} saved.")
                        break
                    except ValueError:
                        print("  Invalid input. Please enter a number.")

        print(f"\nAll results for the selected group in {EventID} have been processed.")
        if not Decision(str(input("Input results for another event? (Y/N): ")).upper()):
            break

def ViewEventResult():
    """
    Fetches raw results, sorts them to generate ranks automatically,
    and displays the final ranked list.
    """
    print("\n--- View Event Results ---")
    EventList()
    EventID = str(input("Enter the Event ID to view results for: ")).upper()

    mycursor.execute("SELECT CAT FROM EVENT_LIST WHERE EID = %s", (EventID,))
    result = mycursor.fetchone()
    if not result:
        print("Error: Invalid Event ID.")
        return
    
    category = result[0]
    # Track events: lower is better (ASC). Field events: higher is better (DESC).
    sort_order = "ASC" if category == "Track" else "DESC"
    unit = "s" if category == "Track" else "m"

    # --- Handle Relay Event (E08) ---
    if EventID == "E08":
        sql = f"""
            SELECT TCODE, RESULT_VALUE FROM EVENT_RESULTS
            WHERE EID = %s AND TCODE IS NOT NULL
            ORDER BY RESULT_VALUE {sort_order}
        """
        mycursor.execute(sql, (EventID,))
        results = mycursor.fetchall()
        headers = ["Rank", "Team Code", f"Result ({unit})"]

        # Add rank to the data
        ranked_results = []
        last_result_value = None
        display_rank = 0
        
        for i, row in enumerate(results, 1):
            current_result_value = row[1]
            # If the result is different from the last one, the rank is the current position
            if current_result_value != last_result_value:
                display_rank = i
            # If it's a tie, display_rank remains the same as the previous competitor
            ranked_results.append((display_rank, *row))
            last_result_value = current_result_value
        
        print(f"\n--- Results for Event: {EventID} ---")
        print(tabulate(ranked_results, headers=headers, tablefmt='psql'))
        

    # --- Handle Individual Events ---
    else:
        Grade = str(input("Enter participant grade (A/B/C): ")).upper()
        Sex = str(input("Enter participant gender (F/M): ")).upper()

        if not ((Grade in ["A", "B", "C"]) and (Sex in ["F", "M"])):
            print("Invalid Grade or Sex.")
            ViewEventResult()
        
        sql = f"""SELECT RES.SID, S.SNAME, S.GRADE, S.SEX, RES.RESULT_VALUE FROM EVENT_RESULTS AS RES, STUDENT_INFO AS S 
        WHERE RES.SID = S.SID AND S.GRADE = %s AND S.SEX = %s AND RES.EID = %s
        ORDER BY S.GRADE, S.SEX, RES.RESULT_VALUE {sort_order}"""

        mycursor.execute(sql, (Grade, Sex, EventID))
        results = mycursor.fetchall()
        headers = ["Rank", "Student ID", "Name", "Grade", "Sex", f"Result ({unit})"]
        
        # Result of different groups and sex will be ranked seperately
        ranked_results = []
        last_result_value = None
        display_rank = 0
        
        for i, row in enumerate(results, 1):
            current_result_value = row[4]
            # If the result is different from the last one, the rank is the current position
            if current_result_value != last_result_value:
                display_rank = i
            # If it's a tie, display_rank remains the same as the previous competitor
            ranked_results.append((display_rank, *row))
            last_result_value = current_result_value
        
        print(f"\n--- Results for Event: {EventID} / Grade {Grade} / {Sex} ---")
        print(tabulate(ranked_results, headers=headers, tablefmt='psql'))
    

    if not ranked_results:
        print(f"No results have been recorded for event {EventID} yet.")
        return
    
    

    
        
#Main loop
print("Welcome to the ABC School Sports Day Registration and Management System") #Greeting

#Login
identity = IdentitySelection()
ID = Login(identity)

#Teacher System
while identity == "1":
    mycursor.execute("SELECT * FROM STUDENTS_ENROLLMENT_FUNCTION_STATE") 
    state = "".join(map(str, mycursor.fetchone()))
    print("\nMain Menu:\n1. List of participants for each events\n2. Events result input\n3. Preview of event results\n4. Disable or enable students' enrollment function\n5. Exit")
    option = input("Please choose the function you want to process: ")
    if option == "1":
        ViewParticipants()
    elif option == "2":
        if state == "1":
            print("Please disable student enrollment function before inputing result")
            state = DisableEnableStudentEnrollmentFunction()
        elif state == "0":
            EventsResultInput()
    elif option == "3":
        ViewEventResult()
    elif option == "4":
        DisableEnableStudentEnrollmentFunction()
    elif option == "5":
        break
    else:
        print("Invalid input\n")

#Student System
while identity == "2":
    mycursor.execute("SELECT * FROM STUDENTS_ENROLLMENT_FUNCTION_STATE") 
    state = "".join(map(str, mycursor.fetchone()))
    print("\nMain Menu:\n1. Enrollment of events\n2. Delete enrolled Event\n3. Your enrolled event\n4. List participant of each event\n5. Event results\n6. Exit")
    option = input("Please choose the function you want to process: ")
    if option == "1":
        if state == "1": #Check the state of enrollment function
            Enrollment(ID)
        else:
            print("\nThe enrollment system was disabled already, you may check your enrolled event or result.\n")
    elif option == "2":
        if state == "1": #Check the state of enrollment function
            EnrollmentCancellation(ID)
        else:
            print("\nThe enrollment system was disabled already, you may check your enrolled eventor result.\n")
    elif option == "3":
        ViewEnrolledEvent(ID)
    elif option == "4":
        if state == "1": #Check the state of enrollment function
            print("\nEnrollment process still proceeding, you can only view the participant list after the enrollment period.\n")
        else:
            ViewParticipants()
    elif option == "5":
        ViewEventResult()
    elif option == "6":
        break
    else:
        print("Invalid input\n")

mydb.close()
