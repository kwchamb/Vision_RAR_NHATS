/* NHATS_Round_5_SP_Read_V2.SAS - Final File */

/* Section #1 - Creating the Formats */


PROC FORMAT ;

    VALUE release
	   -1 = '-1 Inapplicable'
        1 = '1 Main Sample'
        2 = '2 Reserve Sample'
        9 = '9 New Release Sample';

    VALUE STAT_DTa
          4 = " 4 April"
          5 = " 5 May"
          6 = " 6 June"
          7 = " 7 July"
          8 = " 8 August"
          9 = " 9 September"
         10 = "10 October"
         11 = "11 November"
         99 = "99 Prior to start of field work"
         -1 = '-1 Inapplicable';

    VALUE $DISP
          '10' = "10 Not Available "
          '11' = "11 Ready"
          '12' = "12 Started "
          '20' = "20 Final "
          '24' = "24 Not Required "
          '60' = "60 Complete "
          '61' = "61 Complete, NH facility"
          '62' = "62 Complete SP Deceased, Proxy Intv"
          '63' = "63 Complete SP, FQ not complete"
          '64' = "64 Complete FQ, SP not complete"
          '75' = "75 Physically/mentally unable to participate, no proxy"
          '76' = "76 Too ill to participate, no proxy"
          '77' = "77 Refusal, SP"
          '78' = "78 Language barrier"
          '79' = "79 Unable to locate"
          '80' = "80 Unavailable during field period"
          '82' = "82 Outside of PSU"
          '83' = "83 Ineligible"
          '85' = "85 Refusal, facility"
          '86' = "86 Deceased"
          '87' = "87 Refusal, proxy"
          '88' = "88 Work stopped"    ;

VALUE DISP_a
          10 = "10 Not Available"
          11 = "11 Ready"
          12 = "12 Started"
          20 = "20 Final"
          24 = "24 Not Required"
          60 = "60 Complete"
          61 = "61 Complete, NH facility"
          62 = "62 Complete SP Deceased, Proxy Intv"
          63 = "63 Complete SP, FQ not complete"
          64 = "64 Complete FQ, SP not complete "
          75 = "75 Physically/mentally unable to participate, no proxy"
          76 = "76 Too ill to participate, no proxy"
          77 = "77 Refusal, SP"
          78 = "78 Language barrier"
          79 = "79 Unable to locate"
          80 = "80 Unavailable during field period"
          82 = "82 Outside of PSU"
          83 = "83 Ineligible"
          85 = "85 Refusal, facility"
          86 = "86 Deceased"
          87 = "87 Refusal, proxy"
          88 = "88 Work stopped"    ;

    VALUE DISP_
          10 = "10 Not Available"
          11 = "11 Ready"
          12 = "12 Started"
          20 = "20 Final"
          24 = "24 Not Required";

    VALUE DISP_F
     -1 = '-1 Inapplicable'
          10 = "10 Not Available"
          11 = "11 Ready"
          12 = "12 Started"
          20 = "20 Final"
          24 = "24 Not Required"
          60 = "60 Complete"
          61 = "61 Complete, NH facility"
          62 = "62 Complete SP Deceased, Proxy Intv"
          63 = "63 Complete SP, FQ not complete"
          64 = "64 Complete FQ, SP not complete "
          75 = "75 Physically/mentally unable to participate, no proxy"
          76 = "76 Too ill to participate, no proxy"
          77 = "77 Refusal, SP"
          78 = "78 Language barrier"
          79 = "79 Unable to locate"
          80 = "80 Unavailable during field period"
		  81 = "81 Final deceased, new sample only"
          82 = "82 Outside of PSU"
          83 = "83 Ineligible"
          85 = "85 Refusal, facility"
          86 = "86 Deceased"
          87 = "87 Refusal, proxy"
          88 = "88 Work stopped"
          89 = "89 Final, Other Specify";

    VALUE RFDK
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

    VALUE $RFDK_F
    '-7' = '-7 RF'
    '-8' = '-8 DK'
    '-1' = '-1 Inapplicable'
    '-9' = '-9 Missing';

    VALUE RFDK_F
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

VALUE RFDK_I
     0 = ' 0 No'
     1 = ' 1 Yes'
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

VALUE RFDK_B
    -1 = '-1 Inapplicable'
    1 = '1 Yes-Breakoff';

VALUE $RFDK_C
    '-1' = '-1 Inapplicable'
    'CL' ='CL - Closing'
    'EW' ='EW - Economic Well-Being'
    'FQ' ='FQ - Facility Questionnaire'
    'HL' ='HL - Helper'
    'HW' ='HW - Height and Weight'
    'IP' ='IP - Insurance Plans'
    'LF' ='LF - Labor Force'
    'PA' ='PA - Participation'
    'PE' ='PE - Performance'
    'WB' ='WB - Well-being' ;

VALUE $RFDK_2C
    '-1' = '-1 Inapplicable'
    '-7' = '-7 RF'
    '-8' = '-8 DK'
    '-9' = '-9 Missing';

    VALUE RFDK_Y
     1 = ' 1 Yes'
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

    VALUE RFDK_YN
     1 = ' 1 Yes'
     2 = ' 2 No'
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

    VALUE DSTRP_G
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing'
    1 =  '1 X condition and word color condition accuracy below threshold (less than .42)'
    2 =  '2 word condition only below threshold (less than .42)'
    3 =  '3 X condition and word color condition meet criteria for accuracy'
    4 =  '4 fewer than 50% of X and word color condition trials answered'
    999 = '999 X condition only below threshold (less than .42)';

    VALUE DSTRP_R
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -999 = '-999 Inapplicable'
    other = 'Values ranging between -.353 and 1.115';

    VALUE DSTRP_M
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -999 = '-999 Inapplicable'
    other = 'Values ranging between -544.732 and 924.863';

VALUE FQ_4F
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
          1='1 YES'
          2='2 NO';

  VALUE CHILDDEC
    1 =  '1 CHILD DECEASED'
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE W200001W
    12 = "12 STARTED"
    20 = "20 COMPLETE"
    21 = "21 INELIGIBLE - NOT 65+"   ;

  VALUE W200008x
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 UNDER 20"
    2 = "2 20-24"
    3 = "3 25-29"
    4 = "4 30-34"
    5 = "5 35-39"
    6 = "6 40-44"
    7 = "7 45-49"
    8 = "8 50-54"
    9 = "9 55-59"
    10 = "10 60-64"
    11 = "11 65-69"
    12 = "12 70-74"
    13 = "13 75-79"
    14 = "14 80-84"
    15 = "15 85-89"
    16 = "16 90 +";

  VALUE W200009W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 SAMPLE PERSON"
    2 = "2 SPOUSE/ PARTNER"
    3 = "3 DAUGHTER"
    4 = "4 SON"
    5 = "5 DAUGHTER-IN-LAW"
    6 = "6 SON-IN-LAW"
    7 = "7 STEPDAUGHTER"
    8 = "8 STEPSON"
    9 = "9 SISTER"
    10 = "10 BROTHER"
    11 = "11 SISTER-IN-LAW"
    12 = "12 BROTHER-IN-LAW"
    13 = "13 MOTHER"
    14 = "14 STEPMOTHER"
    15 = "15 MOTHER-IN-LAW"
    16 = "16 FATHER"
    17 = "17 STEPFATHER"
    18 = "18 FATHER-IN-LAW"
    19 = "19 GRANDDAUGHTER"
    20 = "20 GRANDSON"
    21 = "21 NIECE"
    22 = "22 NEPHEW"
    23 = "23 AUNT"
    24 = "24 UNCLE"
    25 = "25 COUSIN"
    26 = "26 STEPDAUGHTER'S SON/ DAUGHTER"
    27 = "27 STEPSON'S SON/ DAUGHTER"
    28 = "28 DAUGHTER-IN-LAW'S SON/ DAUGHTER"
    29 = "29 SON-IN-LAW'S SON/ DAUGHTER"
    30 = "30 BOARDER/RENTER"
    31 = "31 PAID AIDE/ HOUSEKEEPER/ EMPLOYEE"
    32 = "32 ROOMMATE"
    33 = "33 EX-WIFE/ EX-HUSBAND"
    34 = "34 BOYFRIEND/ GIRLFRIEND"
    35 = "35 NEIGHBOR"
    36 = "36 FRIEND"
    37 = "37 SOMEONE/SERVICE AT THE PLACE SP LIVES/LIVED"
    38 = "38 CO-WORKER"
    39 = "39 MINISTER, PRIEST, OR OTHER CLERGY"
    40 = "40 PSYCHIATRIST, PSYCHOLOGIST, COUNSELOR, OR THERAPIST"
    41 = "41 DECEASED SPOUSE/PARTNER"
    91 = "91 OTHER RELATIVE"
    92 = "92 OTHER NONRELATIVE"   ;

   VALUE W200002W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 MALE"
    2 = "2 FEMALE";

   VALUE W200005W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 NO SCHOOLING COMPLETED"
    2 = "2 1ST-8TH GRADE"
    3 = "3 9TH-12TH GRADE (NO DIPLOMA)"
    4 = "4 HIGH SCHOOL GRADUATE (HIGH SCHOOL DIPLOMA OR EQUIVALENT)"
    5 = "5 VOCATIONAL, TECHNICAL, BUSINESS, OR TRADE SCHOOL CERTIFICATE OR DIPLOMA (BEYOND HIGH SCHOOL LEVEL)"
    6 = "6 SOME COLLEGE BUT NO DEGREE"
    7 = "7 ASSOCIATE'S DEGREE"
    8 = "8 BACHELOR'S DEGREE"
    9 = "9 MASTER'S, PROFESSIONAL, OR DOCTORAL DEGREE"  ;

  VALUE W200010W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 MARRIED"
    2 = "2 LIVING WITH A PARTNER"
    3 = "3 SEPARATED"
    4 = "4 DIVORCED"
    5 = "5 WIDOWED"
    6 = "6 NEVER MARRIED";

  VALUE W200011W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO"
    7 = "7 PREVIOUSLY REPORTED"  ;
VALUE W200012W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 REGULAR"
    2 = "2 VARIED"  ;

   VALUE W200013W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 SP AND/OR FAMILY"
    2 = "2 GOVERNMENT PROGRAM"
    3 = "3 INSURANCE"
    91 = "91 OTHER (SPECIFY)"   ;

  VALUE W200015W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1='1 HOURLY'
    2='2 WEEKLY'
    3='3 MONTHLY'
    4='4 DID NOT PAY IN LAST MONTH'
	91 = "91 OTHER (SPECIFY)"   ;

  VALUE W200016W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 MEDICAID"
    2 = "2 MEDICARE"
    3 = "3 STATE PROGRAM"
    91 = "91 OTHER (SPECIFY)"   ;

  VALUE W200018W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 FREE-STANDING (DETACHED) SINGLE HOUSE"
    2 = "2 SINGLE HOUSE BUT ATTACHED TO OTHERS (ROW HOUSE, TOWNHOUSE, DUPLEX, TRIPLEX, OR TRIPLE DECKER)"
    3 = "3 MOBILE HOME OR TRAILER"
    4 = "4 MULTI-UNIT (2+) BUILDING"
    91 = "91 OTHER (SPECIFY)"  ;

  VALUE W200020W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 HOME"
    2 = "2 MULTI-UNIT"
    3 = "3 OTHER"  ;

  VALUE W200021W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 BUILDING HAS ONE FLOOR"
    2 = "2 BUILDING HAS MULTIPLE FLOORS"   ;

  VALUE W200022W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 HOME"
    2 = "2 APARTMENT"
    3 = "3 ROOM"
    4 = "4 UNIT"
    5 = "5 SUITE"
    6 = "6 SOMETHING ELSE (SPECIFY)"  ;

  VALUE W200030W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 SAMPLE PERSON (SP)"
    2 = "2 PROXY"  ;

  VALUE W200032W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 HOSPITAL"
    2 = "2 NURSING HOME/REHAB CENTER"
    91 = "91 OTHER (SPECIFY)"  ;

  VALUE W200035W
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 SELF"
    2 = "2 SPOUSE/ PARTNER"
    3 = "3 DAUGHTER"
    4 = "4 SON"
    5 = "5 DAUGHTER-IN-LAW"
    6 = "6 SON-IN-LAW"
    7 = "7 STEPDAUGHTER"
    8 = "8 STEPSON"
    9 = "9 SISTER"
    10 = "10 BROTHER"
    11 = "11 SISTER-IN-LAW"
    12 = "12 BROTHER-IN-LAW"
    13 = "13 MOTHER"
    14 = "14 STEPMOTHER"
    15 = "15 MOTHER-IN-LAW"
    16 = "16 FATHER"
    17 = "17 STEPFATHER"
    18 = "18 FATHER-IN-LAW"
    19 = "19 GRANDDAUGHTER"
    20 = "20 GRANDSON"
    21 = "21 NIECE"
    22 = "22 NEPHEW"
    23 = "23 AUNT"
    24 = "24 UNCLE"
    25 = "25 COUSIN"
    26 = "26 STEPDAUGHTER'S SON/ DAUGHTER"
    27 = "27 STEPSON'S SON/ DAUGHTER"
    28 = "28 DAUGHTER-IN-LAW'S SON/ DAUGHTER"
    29 = "29 SON-IN-LAW'S SON/ DAUGHTER"
    30 = "30 BOARDER/RENTER"
    31 = "31 PAID AIDE/ HOUSEKEEPER/ EMPLOYEE"
    32 = "32 ROOMMATE"
    33 = "33 EX-WIFE/ EX-HUSBAND"
    34 = "34 BOYFRIEND/ GIRLFRIEND"
    35 = "35 NEIGHBOR"
    36 = "36 FRIEND"
    37 = "37 SOMEONE/SERVICE FROM THE PLACE SP LIVES/DIED"
    38 = "38 CO-WORKER"
    39 = "39 MINISTER, PRIEST, OR OTHER CLERGY"
    40 = "40 PSYCHIATRIST, PSYCHOLOGIST, COUNSELOR, OR THERAPIST"
    91 = "91 OTHER RELATIVE"
    92 = "92 OTHER NONRELATIVE"  ;

  VALUE W200036W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 VERY FAMILIAR"
    2 = "2 SOMEWHAT FAMILIAR"
    3 = "3 A LITTLE FAMILIAR"
    4 = "4 NOT AT ALL FAMILIAR"  ;

  VALUE W200037W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES, SAME ADDRESS"
    2 = "2 NO, DIFFERENT ADDRESS"
    3 = "3 YES, SAME ADDRESS WITH MINOR CORRECTIONS"  ;

  VALUE W200038W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 JANUARY"
    2 = "2 FEBRUARY"
    3 = "3 MARCH"
    4 = "4 APRIL"
    5 = "5 MAY"
    6 = "6 JUNE"
    7 = "7 JULY"
    8 = "8 AUGUST"
    9 = "9 SEPTEMBER"
    10 = "10 OCTOBER"
    11 = "11 NOVEMBER"
    12 = "12 DECEMBER"  ;

  VALUE W200039W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 2011"
    2 = "2 2012"
    3 = "3 YEAR2013"
    4 = "4 YEAR2014"
    5 = "5 YEAR2015"
    6 = "6 YEAR2016"
    7 = "7 YEAR2017"
    8 = "8 YEAR2018"
    9 = "9 YEAR2019"
    10 = "10 YEAR2020"  ;

  VALUE W200040W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 2011"
    2 = "2 2012"  ;

  VALUE W200041W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 AT SPS OR SOMEONE ELSES HOME"
    2 = "2 IN A HOSPITAL"
    3 = "3 IN A NURSING HOME"
    4 = "4 IN A HOSPICE RESIDENCE"
    5 = "5 IN TRANSIT (AMBULANCE TO HOSPITAL)"
    91 = "91 SOMEWHERE ELSE (SPECIFY)";

  VALUE W200042W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 SP'S HOME"
    2 = "2 SOMEONE ELSE'S HOME"  ;

  VALUE W200043W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 INTENSIVE CARE UNIT"
    2 = "2 PALLIATIVE CARE UNIT"
    3 = "3 INPATIENT HOSPICE UNIT"
    4 = "4 EMERGENCY ROOM"
    5 = "5 ANOTHER KIND OF UNIT"  ;

  VALUE W200044W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 HOSPICE AT A HOSPITAL"
    2 = "2 HOSPICE AT A NURSING HOME"
    3 = "3 RESIDENTIAL HOSPICE"
    4 = "4 OTHER HOSPICE"  ;

  VALUE W200045W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 DAYS"
    2 = "2 WEEKS"
    3 = "3 MONTHS"
    4 = "4 YEARS"  ;

  VALUE W200046W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 AT SP'S HOME"
    2 = "2 IN A HOSPITAL"
    3 = "3 IN A NURSING HOME"
    4 = "4 IN A HOSPICE RESIDENCE"
    91 = "91 SOMEWHERE ELSE (SPECIFY)"  ;

  VALUE W200047W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 EVERY DAY"
    2 = "2 MOST DAYS"
    3 = "3 SOME DAYS"
    4 = "4 RARELY"
    5 = "5 NOT AT ALL"  ;

  VALUE W200048W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN WAS NEEDED"
    2 = "2 MORE THAN WAS NEEDED"
    3 = "3 ABOUT RIGHT AMOUNT"  ;

  VALUE W200049W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO"
    3 = "3 DOES NOT APPLY/NO CARE IN LAST MONTH OF LIFE"  ;

  VALUE W200050W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 ALWAYS"
    2 = "2 USUALLY"
    3 = "3 SOMETIMES"
    4 = "4 NEVER"
    5 = "5 DOES NOT APPLY/NO CARE IN LAST MONTH OF LIFE"  ;

  VALUE W200051W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 EXCELLENT"
    2 = "2 VERY GOOD"
    3 = "3 GOOD"
    4 = "4 FAIR"
    5 = "5 POOR"  ;

  VALUE W200052W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 NOT AT ALL"
    2 = "2 SEVERAL DAYS"
    3 = "3 MORE THAN HALF THE DAYS"
    4 = "4 NEARLY EVERY DAY"  ;

  VALUE W200053W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 EVERY NIGHT (7 NIGHTS A WEEK)"
    2 = "2 MOST NIGHTS (5-6 NIGHTS A WEEK)"
    3 = "3 SOME NIGHTS (2-4 NIGHTS A WEEK)"
    4 = "4 RARELY (ONCE A WEEK OR LESS)"
    5 = "5 NEVER"  ;

  VALUE W200054W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 EVERY NIGHT (7 NIGHTS A WEEK)"
    2 = "2 MOST NIGHTS (5-6 NIGHTS A WEEK)"
    3 = "3 SOME NIGHTS (2-4 NIGHTS A WEEK)"
    4 = "4 RARELY (ONCE A WEEK OR LESS)"
    5 = "5 NEVER"
    7 = "7 DON'T WAKE UP/NOT A PROBLEM"  ;

  VALUE W200055W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 PRIVATE RESIDENCE"
    2 = "2 A GROUP HOME, BOARD AND CARE, OR SUPERVISED HOUSING"
    3 = "3 ASSISTED LIVING FACILITY OR CONTINUING CARE RETIREMENT COMMUNITY (CCRC)"
    4 = "4 RELIGIOUS GROUP QUARTERS"
    91 = "91 OTHER (SPECIFY)"  ;

  VALUE W200056W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO"
    7 = "7 PLACE DOES NOT HAVE A NAME"  ;

  VALUE W200057W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 APARTMENT"
    2 = "2 ROOM"
    3 = "3 UNIT"
    4 = "4 SUITE"
    91 = "91 SOMETHING ELSE (SPECIFY)"  ;

  VALUE W200058W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO, DIFFERENT PERSON"
    3 = "3 NO, NAME MISSPELLED"  ;

   VALUE W200060W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 PRIVATE RESIDENCE"
    2 = "2 A GROUP HOME, BOARD AND CARE, OR SUPERVISED HOUSING"
    3 = "3 ASSISTED LIVING FACILITY OR CONTINUING CARE RETIREMENT COMMUNITY (CCRC)"
    5 = "5 NURSING HOME"
    91 = "91 OTHER (SPECIFY)"  ;

  VALUE W200061W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 SEPARATION OR DIVORCE"
    2 = "2 DECEASED"
    3 = "3 MOVED ELSEWHERE"
    5 = "5 LAST INTERVIEW INFORMATION INCORRECT"
    8 = "8 OTHER REASON"   ;

  VALUE W200067W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 COMMON OR SHARED ENTRANCE"
    2 = "2 ENTRANCE DIRECTLY INTO HOME"  ;

  VALUE W200068W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1"
    2 = "2"
    3 = "3"
    4 = "4+"  ;

  VALUE W200069W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 ALL ITEMS HERE"
    2 = "2 ADDED ONE OR MORE ITEMS"  ;

  VALUE W200070W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 MORE THAN $500"
    2 = "2 LESS THAN $500"
    3 = "3 JUST ABOUT $500"  ;

  VALUE W200071W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 MORE THAN $1,000"
    2 = "2 LESS THAN $1,000"
    3 = "3 JUST ABOUT $1,000"  ;

  VALUE W200072W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 MORE THAN $100"
    2 = "2 LESS THAN $100"
    3 = "3 JUST ABOUT $100"  ;

  VALUE W200073W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO"
    7 = "7 YES, DOESNT KNOW HOW TO USE A COMPUTER"  ;

  VALUE W200074W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 MOST DAYS"
    2 = "2 SOME DAYS"
    3 = "3 RARELY"  ;

  VALUE W200076W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO"
    7 = "7 DEAF"  ;

  VALUE W200077W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO"
    7 = "7 BLIND"  ;

  VALUE W200078W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 EVERY DAY (7 DAYS A WEEK)"
    2 = "2 MOST DAYS (5-6 DAYS A WEEK)"
    3 = "3 SOME DAYS (2-4 DAYS A WEEK)"
    4 = "4 RARELY (ONCE A WEEK OR LESS)"
    5 = "5 NEVER"  ;

  VALUE W200080W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES, A CHANGE"
    2 = "2 NO, NO CHANGE"
    3 = "3 DEMENTIA/ALZHEIMER'S REPORTED BY PROXY"  ;

  VALUE W200081W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 SP HAS DEMENTIA/ALZHEIMER'S/ NOT ABLE"
    2 = "2 SP IS UNABLE TO SPEAK"
    3 = "3 SP IS UNABLE TO HEAR"
    4 = "4 SP REFUSED"
    5 = "5 PROXY REFUSED"
    6 = "6 SP NOT PRESENT"
    7 = "7 SP TOO ILL"
    8 = "8 SP LANGUAGE BARRIER"
    91 = "91 OTHER (SPECIFY)"  ;

  VALUE W200082W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 MUCH BETTER"
    2 = "2 BETTER"
    3 = "3 SAME"
    4 = "4 WORSE"
    5 = "5 MUCH WORSE"  ;

  VALUE W200083W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO/DON'T KNOW"  ;

  VALUE W200084W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 CONTINUE WITH ACTIVITY"
    2 = "2 SP REFUSES ACTIVITY"  ;

  VALUE W200085W
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "Word[1]"
    2 = "Word[2]"
    3 = "Word[3]"
    4 = "Word[4]"
    5 = "Word[5]"
    6 = "Word[6]"
    7 = "Word[7]"
    8 = "Word[8]"
    9 = "Word[9]"
    10 = "Word[10]"
    91 = "91 NO WORDS REMEMBERED"
    92 = "92 REFUSED"  ;

  VALUE W200086W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 DIFFICULTY HEARING ANY OF THE WORDS"
    2 = "2 INTERRUPTION OCCURRED WHILE LIST WAS BEING READ"
    91 = "91 OTHER PROBLEM (SPECIFY)"
    92 = "92 NO PROBLEMS OCCURRED"
    97 = "97 SP REFUSED WORD RECALL TASK"  ;

  VALUE W200087W
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 SP ATTEMPTED CLOCK DRAWING"
    2 = "2 SP DID NOT ATTEMPT CLOCK DRAWING"
    97 = "3 SP REFUSED CLOCK DRAWING"  ;

  VALUE W200089W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 EVERY DAY (7 DAYS A WEEK)"
    2 = "2 MOST DAYS (5-6 DAYS A WEEK)"
    3 = "3 SOME DAYS (2-4 DAYS A WEEK)"
    4 = "4 RARELY (ONCE A WEEK OR LESS)"
    5 = "5 NEVER"  ;

  VALUE W200090W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 EVERY TIME"
    2 = "2 MOST TIMES"
    3 = "3 SOMETIMES"
    4 = "4 RARELY"
    5 = "5 NEVER"  ;

  VALUE W200092W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 MOST TIMES"
    2 = "2 SOMETIMES"
    3 = "3 RARELY"
    4 = "4 NEVER"  ;

  VALUE W200093W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 NONE"
    2 = "2 A LITTLE"
    3 = "3 SOME"
    4 = "4 A LOT"  ;

  VALUE W200094W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 MORE OFTEN"
    2 = "2 LESS OFTEN"
    3 = "3 ABOUT THE SAME"  ;

  VALUE W200095W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 JANUARY"
    2 = "2 FEBRUARY"
    3 = "3 MARCH"
    4 = "4 APRIL"
    5 = "5 MAY"
    6 = "6 JUNE"
    7 = "7 JULY"
    8 = "8 AUGUST"
    9 = "9 SEPTEMBER"
    10 = "10 OCTOBER"
    11 = "11 NOVEMBER"
    12 = "12 DECEMBER"
    90 = "90 LAST INTERVIEW INFORMATION INCORRECT"  ;

  VALUE W200096W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO"
    90 = "90 LAST INTERVIEW INFORMATION INCORRECT"  ;

  VALUE W200097W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO / NO LONGER DRIVE"  ;

  VALUE W200098W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO"
    7 = "7 NO, NO RAIN OR BAD WEATHER"  ;

  VALUE W200099W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 ALWAYS DID IT BY SELF"
    2 = "2 ALWAYS DID IT TOGETHER WITH SOMEONE ELSE"
    3 = "3 SOMEONE ELSE ALWAYS DID IT"
    4 = "4 IT VARIED (MORE THAN ONE WAY)"
    5 = "5 NOT DONE IN LAST MONTH"  ;

  VALUE W200102W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 MORE OFTEN"
    2 = "2 LESS OFTEN"
    3 = "3 SAME"  ;

  VALUE W200106W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO"
    7 = "7 ALWAYS FED THROUGH IV OR TUBE"  ;

  VALUE W200107W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 EVERY TIME"
    2 = "2 MOST TIMES"
    3 = "3 SOMETIMES"
    4 = "4 RARELY"  ;

  VALUE W200109W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 SHOWERING"
    2 = "2 TAKING BATHS"
    3 = "3 WASHING UP SOME OTHER WAY"  ;

  VALUE W200114W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 VERY IMPORTANT"
    2 = "2 SOMEWHAT IMPORTANT"
    3 = "3 NOT SO IMPORTANT"  ;

  VALUE W200115W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO"
    95 = "95 NO ACTIVITY LISTED"  ;

  VALUE W200116W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LEFT"
    2 = "2 RIGHT"
    3 = "3 BOTH"  ;

  VALUE W200117W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LEFT SIDE"
    2 = "2 RIGHT SIDE"
    3 = "3 BOTH SIDES"  ;

  VALUE W200118W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 ONE SIDE"
    2 = "2 BOTH SIDES"  ;

  VALUE W200119W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 RECEIVE ALL TREATMENTS"
    2 = "2 STOP/REJECT ALL TREATMENTS"  ;

  VALUE W200120W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LIVING IN THEIR OWN HOME WITH HELP FROM FRIENDS AND FAMILY"
    2 = "2 LIVING IN THEIR OWN HOME WITH HELP FROM SOMEONE PAID TO COME IN"
    3 = "3 LIVING WITH AN ADULT CHILD"
    4 = "4 LIVING IN AN ASSISTED LIVING FACILITY OR CONTINUING CARE RESIDENCE"
    5 = "5 LIVING IN A NURSING HOME"  ;

  VALUE W200121W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO"
    3 = "3 DOESNT HAVE ANY MONEY TO PAY A CAREGIVER"
    4 = "4 WOULD NOT USE A PAID CAREGIVER"  ;

  VALUE W200122W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 MAKE DECISIONS WITHOUT MUCH ADVICE FROM THEM"
    2 = "2 GET THEIR ADVICE AND THEN MAKE DECISIONS"
    3 = "3 MAKE DECISIONS TOGETHER"
    4 = "4 LEAVE DECISIONS UP TO THEM"  ;

  VALUE W200123W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 HANDLE MOSTLY BY SELF"
    2 = "2 HANDLE TOGETHER WITH FAMILY OR CLOSE FRIENDS"
    3 = "3 FAMILY OR CLOSE FRIENDS MOSTLY HANDLE THESE THINGS"
    4 = "4 IT VARIES"  ;

  VALUE W200124W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 NEVER"
    2 = "2 RARELY"
    3 = "3 SOMETIMES"
    4 = "4 OFTEN"  ;

  VALUE W200126W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 AGREE A LOT"
    2 = "2 AGREE A LITTLE"
    3 = "3 DO NOT AGREE"  ;

  VALUE W200127W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 AGREE A LOT"
    2 = "2 AGREE A LITTLE"
    3 = "3 AGREE NOT AT ALL"  ;

  VALUE W200129W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 less than $1,000,"
    2 = "2 $1,000 to less than $2,000,"
    3 = "3 $2,000 to less than $3,000,"
    4 = "4 $3,000 to less than $5,000, or"
    5 = "5 $5,000 or more?"  ;

  VALUE W200131W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO"
    3 = "3 RETIRED/DON'T WORK ANYMORE"  ;

  VALUE W200132W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 EVERY WEEK"
    2 = "2 EVERY TWO WEEKS"
    3 = "3 TWO TIMES A MONTH"
    4 = "4 ONCE A MONTH"
    5 = "5 DAILY"
    91 = "91 OTHER SCHEDULE (SPECIFY)"  ;

  VALUE W200133W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 OWN"
    2 = "2 RENT"
    3 = "3 SOME OTHER ARRANGEMENT"  ;

  VALUE W200134W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 PAID OFF"
    2 = "2 STILL MAKE PAYMENTS"
    3 = "3 REVERSE MORTGAGE"  ;

  VALUE W200135W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 less than $250,"
    2 = "2 $250-$499,"
    3 = "3 $500-$999, or"
    4 = "4 $1,000 or more?"  ;
  VALUE W500135W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 less than $250"
    2 = "2 $250 to less than $500"
    3 = "3 $500 to less than $1,000"
    4 = "4 $1,000 to less than $3,000" 
	5 = "5 $3,000 to less than $5,000"
	6 = "6 $5,000 or more?"  ;
  VALUE W200136W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 5 YEARS"
    2 = "2 10 YEARS"
    3 = "3 LONGER THAN 10 YEARS"  ;

  VALUE W200137W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 less than $50,000,"
    2 = "2 between $50,000 and $100,000, or"
    3 = "3 over $100,000?"  ;

  VALUE W200138W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 less than $50,000,"
    2 = "2 $50,000-$74,999,"
    3 = "3 $75,000-$99,999,"
    4 = "4 $100,000-$199,999,"
    5 = "5 $200,000-$299,999,"
    6 = "6 $300,000-$499,999,"
    7 = "7 $500,000-$749,999, or"
    8 = "8 $750,000 or more?"  ;

  VALUE W200139W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 PAY OFF BALANCE"
    2 = "2 PAY MINIMUM"
    3 = "3 PAY MORE THAN MINIMUM, BUT NOT ENTIRE BALANCE"
    4 = "4 DON'T HAVE ANY CREDIT CARDS"  ;

  VALUE W200140W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 less than $1,000,"
    2 = "2 $1,000 - $1,999,"
    3 = "3 $2,000 - $3,999,"
    4 = "4 $4,000 - $5,999,"
    5 = "5 $6,000 - $9,999,"
    6 = "6 $10,000 - $19,999, or"
    7 = "7 $20,000 or more?"  ;

  VALUE W200141W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 MOST"
    2 = "2 SOME"
    3 = "3 A LITTLE"  ;

  VALUE W200142W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 less than $500,"
    2 = "2 $500 - $999,"
    3 = "3 $1,000 - $1,999,"
    4 = "4 $2,000 - $3,999,"
    5 = "5 $4,000 - $5,999,"
    6 = "6 $6,000 - $9,999,"
    7 = "7 $10,000 - $19,999, or"
    8 = "8 $20,000 or more?"  ;

  VALUE W200146W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 NEARLY EVERY DAY"
    2 = "2 MORE THAN HALF THE DAYS"
    3 = "3 SEVERAL DAYS (LESS THAN HALF)"
    4 = "4 A FEW DAYS"  ;

  VALUE W200147W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 INCLUDED"
    2 = "2 EXTRA CHARGE"  ;

  VALUE W200148W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 Yes"  ;

VALUE F200006W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 FREE STANDING NURSING HOME"
    2 = "2 FREE STANDING ASSISTED LIVING FACILITY"
    3 = "3 NURSING HOME AND ASSISTED LIVING FACILITY"
    4 = "4 CONTINUING CARE RETIREMENT COMMUNITY (CCRC)"
    5 = "5 ADULT FAMILY CARE HOME"
    6 = "6 GROUP HOME"
    7 = "7 BOARD AND CARE HOME"
    8 = "8 RETIREMENT COMMUNITY OR SENIOR HOUSING (NOT CCRC)"
    91 = "91 OTHER (SPECIFY)"  ;

  VALUE F200007W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO"  ;

  VALUE F200008W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 INDEPENDENT LIVING"
    2 = "2 ASSISTED LIVING"
    3 = "3 SPECIAL CARE, MEMORY CARE, OR ALZHEIMER'S UNIT"
    4 = "4 NURSING HOME"
    91 = "91 OTHER (SPECIFY)"  ;

  VALUE F200009W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 ASSISTED LIVING"
    2 = "2 NURSING HOME"  ;

  VALUE F200011W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES, SERVICE PROVIDED AS PART OF PACKAGE"
    2 = "2 YES, SERVICE PROVIDED AT AN EXTRA CHARGE"
    3 = "3 NO, SERVICE NOT PROVIDED"  ;

  VALUE F200012W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 SP/FAMILY"
    2 = "2 SOCIAL SECURITY/SSI"
    3 = "3 MEDICAID"
    4 = "4 MEDICARE"
    5 = "5 OTHER SOURCE"  ;

  VALUE I200002W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 Yes"
    2 = "2 No"  ;

  VALUE I200003W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 English"
    2 = "2 Spanish"
    3 = "3 Other (specify)"  ;

  VALUE I200005W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 Friendly and interested"
    2 = "2 Cooperative but not particularly interested"
    3 = "3 Impatient and restless"
    4 = "4 Hostile"  ;

  VALUE I200006W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 Good"
    2 = "2 Fair"
    3 = "3 Poor"  ;

  VALUE I200008W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 All of the time"
    2 = "2 Most of the time"
    3 = "3 Some of the time"
    4 = "4 Only for the cognition and/or performance parts"
    5 = "5 None of the time"  ;

   VALUE I200010W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 Yes"
    2 = "2 No"
    3 = "3 Interview was conducted by telephone"  ;

  VALUE I200012W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 Yes"
    2 = "2 No"
    3 = "3 Not Administered"  ;

  VALUE I200013W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 Yes"
    2 = "2 No"  ;

  VALUE I200016W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 Yes"
    2 = "2 No"
    3 = "3 Entire interview conducted by telephone"  ;

  VALUE I200017W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 Not at all cluttered"
    2 = "2 Somewhat cluttered"
    3 = "3 Very cluttered"
    4 = "4 Could not see other rooms"  ;

  VALUE I200018W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 None"
    2 = "2 A little"
    3 = "3 Some"
    4 = "4 A lot"
    5 = "5 Could not observe"  ;

  VALUE I200019W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 Yes"
    2 = "2 No"
    7 = "7 Could not observe"  ;

/* DERIVED VARIABLE FORMATS */
  VALUE LVGARRG
    1 = '1 Alone'
    2 = '2 With spouse/partner only (spouse/partner in household)'
    3 = '3 With spouse/partner and with others'
    4 = '4 With others only'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE DOUTSFDF
    8 = '8 Not done in last month'
    1 = '1 Did not do by self in last month'
    2 = '2 Did by self in last month/No Difficulty'
    3 = '3 Did by self in last month/Difficulty'
    4 = '4 DKRF Did by self in last month/No Difficulty'
    5 = '5 DKRF Did by self in last month/Difficulty'
    6 = '6 Did by self in last month/DKRF Difficulty'
    7 = '7 DKRF Did by self in last month/DKRF Difficulty'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

VALUE DOUTDEVI
    8 = '8 Not done in last month'
    1 = '1 No use of devices to go outside in last month'
    2 = '2 Use of devices to go outside in last month'
    3 = '3 DKRF If used devices to go outside in last month'
    4 = '4 DKRF If used devices in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE DOUTHELP
    8 = '8 Not done in last month'
    1 = '1 No help to go outside in last month'
    2 = '2 Had help to go outside in last month'
    3 = '3 DKRF If had help to go outside in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE DINSDSFD
    8 = '8 Not done in last month'
    1 = '1 Did not do by self in last month'
    2 = '2 Did by self in last month/No Difficulty'
    3 = '3 Did by self in last month/Difficulty'
    4 = '4 DKRF Did by self in last month/No Difficulty'
    5 = '5 DKRF Did by self in last month/Difficulty'
    6 = '6 Did by self in last month/DKRF Difficulty'
    7 = '7 DKRF Did by self in last month/DKRF Difficulty'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE DINSDDEV
    8 = '8 Not done in last month'
    1 = '1 No use of devices inside in last month'
    2 = '2 Use of devices inside in last month'
    3 = '3 DKRF If used devices inside in last month'
    4 = '4 DKRF On use of devices'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE dinsdhlp
    8 = '8 Not done in last month'
    1 = '1 No help to go around inside in last month'
    2 = '2 Had help to go around inside in last month'
    3 = '3 DKRF If had help to go around inside in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE dbedsfdf
    1 = '1 Did not do by self in last month'
    2 = '2 Did by self in last month/No Difficulty'
    3 = '3 Did by self in last month/Difficulty'
    4 = '4 DKRF Did by self in last month/No Difficulty'
    5 = '5 DKRF Did by self in last month/Difficulty'
    6 = '6 Did by self in last month/DKRF Difficulty'
    7 = '7 DKRF Did by self in last month/DKRF Difficulty'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

   VALUE dbeddevi
    1 = '1 No use of cane or walker to get out of bed in last month'
    2 = '2 Use of cane or walker to get out of bed in last month'
    3 = '3 DKRF If Used cane or walker to get out of bed in last month'
    4 = '4 DKRF If used cane or walker in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE dbedhelp
    1 = '1 No help to get out of bed in last month'
    2 = '2 Had help to get out of bed in last month'
    3 = '3 DKRF If had help to get out of bed in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';


  VALUE dlaunsfd
    1 = '1 Did not do by self in last month'
    2 = '2 Did by self in last month/No Difficulty'
    3 = '3 Did by self in last month/Difficulty'
    4 = '4 DKRF Did by self in last month/No Difficulty'
    5 = '5 DKRF Did by self in last month/Difficulty'
    6 = '6 Did by self in last month/DKRF Difficulty'
    7 = '7 DKRF Did by self in last month/DKRF Difficulty'
    8 = '8 Not done in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';



  VALUE dlaunrea
    1= '1 Health/functioning reason only'
    2= '2 Other reason only'
    3= '3 Both health/functioning and other'
    4= '4 Service/someone from the place SP lives'
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE dshopsfd
    1 = '1 Did not do by self in last month'
    2 = '2 Did by self in last month/No Difficulty'
    3 = '3 Did by self in last month/Difficulty'
    4 = '4 DKRF Did by self in last month/No Difficulty'
    5 = '5 DKRF Did by self in last month/Difficulty'
    6 = '6 Did by self in last month/DKRF Difficulty'
    7 = '7 DKRF Did by self in last month/DKRF Difficulty'
    8 = '8 Not done in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE dshoprea
    1= '1 Health/functioning reason only'
    2= '2 Other reason only'
    3= '3 Both health/functioning and other'
    4= '4 Service/someone from the place SP lives'
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE dmealsfd
    1 = '1 Did not do by self in last month'
    2 = '2 Did by self in last month/No Difficulty'
    3 = '3 Did by self in last month/Difficulty'
    4 = '4 DKRF Did by self in last month/No Difficulty'
    5 = '5 DKRF Did by self in last month/Difficulty'
    6 = '6 Did by self in last month/DKRF Difficulty'
    7 = '7 DKRF Did by self in last month/DKRF Difficulty'
    8 = '8 Not done in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

    VALUE dmealrea
    1= '1 Health/functioning reason only'
    2= '2 Other reason only'
    3= '3 Both health/functioning and other'
    4= '4 Service/someone from the place SP lives'
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE dbanksfd
    1 = '1 Did not do by self in last month'
    2 = '2 Did by self in last month/No Difficulty'
    3 = '3 Did by self in last month/Difficulty'
    4 = '4 DKRF Did by self in last month/No Difficulty'
    5 = '5 DKRF Did by self in last month/Difficulty'
    6 = '6 Did by self in last month/DKRF Difficulty'
    7 = '7 DKRF Did by self in last month/DKRF Difficulty'
    8 = '8 Not done in last month'
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE dbankrea
    1= '1 Health/functioning reason only'
    2= '2 Other reason only'
    3= '3 Both health/functioning and other'
    4= '4 Service/someone from the place SP lives'
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE deatdevi
    1 = '1 No use of adapted utensils in last month'
    2 = '2 Use of adapted utensils in last month'
    8 = '8 Not done in last month'
    3 = '3 DKRF If used adapted utensils in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE deathelp
    1 = '1 No help eating in last month'
    2 = '2 Had help eating in last month'
    3 = '3 DKRF If had help eating in last month'
    8 = '8 Not done in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE deatsfdf
    1 = '1 Did not do by self in last month'
    2 = '2 No Difficulty by self (and when using utensils)'
    3 = '3 Difficulty by self (and when using utensils)'
    6 = '6 Did by self in last month/DKRF Difficulty'
    7 = '7 DKRF Did by self in last month/DKRF Difficulty'
    8 = '8 Not done in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE dbathdev
    1 = '1 No use of grab bars or bath seats in last month'
    2 = '2 Use of grab bars or bath seats in last month'
    3 = '3 DKRF If use of grab bars or bath seats in last month'
    4 = '4 DKRF If had grab bars or bath seats in last month'
    9 = '9 No bars/seats/shower/tub or washes up other way'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE dbathhel
    1 = '1 No help bathing in last month'
    2 = '2 Had help bathing in last month'
    3 = '3 DKRF If had help bathing in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE dbathsfd
    1 = '1 Did not do by self in last month'
    2 = '2 No Difficulty by self (and when using grab bars or tub seat)'
    3 = '3 Difficulty by self (and when using grab bars or tub seat)'
    6 = '6 Did by self in last month/DKRF Difficulty'
    7 = '7 DKRF Did by self in last month/DKRF Difficulty'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE dtoildev
    1 = '1 No use of toileting devices in last month'
    2 = '2 Use of toileting devices in last month'
    3 = '3 DKRF of some and no use of other toileting devices in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE dtoilhel
    1 = '1 No help toileting in last month'
    2 = '2 Had help toileting in last month'
    3 = '3 DKRF If had help toileting in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE dtoilsfd
    1 = '1 Did not do by self in last month'
    2 = '2 No Difficulty by self (and when using toileting devices)'
    3 = '3 Difficulty by self (and when using toileting devices)'
    6 = '6 Did by self in last month/DKRF Difficulty'
    7 = '7 DKRF Did by self in last month/DKRF Difficulty'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE ddresdev
    8 = '8 Not done in last month'
    9 = '9 DKRF If dressed in last month'
    2 = '2 Use of dressing devices in last month'
    1 = '1 No use of dressing devices in last month'
    3 = '3 DKRF If use of dressing devices in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE ddreshel
    8 = '8 Not done in last month'
    9 = '9 DKRF If dressed in last month'
    1 = '1 No help dressing in last month'
    2 = '2 Had help dressing in last month'
    3 = '3 DKRF If had help dressing in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE ddressfd
    1 = '1 Did not do by self in last month'
    2 = '2 No Difficulty by self (and when using dressing devices)'
    3 = '3 Difficulty by self (and when using dressing devices)'
    6 = '6 Did by self in last month/DKRF Difficulty'
    7 = '7 DKRF Did by self in last month/DKRF Difficulty'
    8 = '8 Not done in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';
  VALUE dmedssfd
    1 = '1 Did not do by self in last month'
    2 = '2 Did by self in last month/No Difficulty'
    3 = '3 Did by self in last month/Difficulty'
    4 = '4 DKRF Did by self in last month/No Difficulty'
    5 = '5 DKRF Did by self in last month/Difficulty'
    6 = '6 Did by self in last month/DKRF Difficulty'
    7 = '7 DKRF Did by self in last month/DKRF Difficulty'
    8 = '8 Not done in last month'
    9 = '9 No or DKRF if medications taken in last month'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE dmedsrea
    1 = '1 Health/functioning reason only'
    2 = '2 Other reason only'
    3 = '3 Both heath/functioning and other'
    4 = '4 Service/someone from the place SP lives'
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

  VALUE dmarstat
    1 = '1 Married'
    2 = '2 Living with a partner'
    3 = '3 Separated'
    4 = '4 Divorced'
    5 = '5 Widowed'
    6 = '6 Never married'
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';
  VALUE DSPSAGEC
     -7 = '-7 RF'
     -8 = '-8 DK'
     -1 = '-1 Inapplicable'
     -9 = '-9 Missing'
      1 = " 1 UNDER 50"
      2 = " 2 50-54"
      3 = " 3 55-59"
      4 = " 4 60-64"
      5 = " 5 65-69"
      6 = " 6 70-74"
      7 = " 7 75-79"
      8 = " 8 80-84"
      9 = " 9 85-89"
     10 = "10 90 +"    ;

    VALUE dresid
		-1 = '-1 Inapplicable'
        1 = '1 Community '
        2 = '2 Residential Care Resident not nursing home (SP interview complete)'
        3 = '3 Residential Care Resident not nursing home (FQ only)'
        4 = '4 Nursing Home Resident';
    VALUE f_dresid
		-1 = '-1 Inapplicable'
        1 = '1 Community '
        2 = '2 Residential care not nursing home (SP interview)'
        3 = '3 Residential care not nursing home (FQ only)'
        4 = '4 Nursing home (SP interview)'
        5 = '5 Nursing home (FQ only)'
        6 = '6 Deceased'
        7 = '7 Residential care not nursing home in R1 and R5 (FQ only)'
        8 = '8 Nursing home in R1 and R5 (FQ only)' ;
    VALUE f2dresid
		-1='-1 Inapplicable'
		1 = '1 Community '
        2 = '2 Residential care not nursing home (SP interview)'
        3 = '3 Residential care not nursing home (FQ only)'
        4 = '4 Nursing home (SP interview)'
        5 = '5 Nursing home (FQ only)'
        6 = '6 Deceased'
        7 = '7 Residential care not nursing home in R1 and R2 (FQ only)'
        8 = '8 Nursing home in R1 and R2 (FQ only)' ;
    VALUE f3dresid
		-1='-1 Inapplicable'
		1 = '1 Community '
        2 = '2 Residential care not nursing home (SP interview)'
        3 = '3 Residential care not nursing home (FQ only)'
        4 = '4 Nursing home (SP interview)'
        5 = '5 Nursing home (FQ only)'
        6 = '6 Deceased'
        7 = '7 Residential care not nursing home in R1 and R3 (FQ only)'
        8 = '8 Nursing home in R1 and R3 (FQ only)' ;
    VALUE f4dresid
		-1='-1 Inapplicable'
		1 = '1 Community '
        2 = '2 Residential care not nursing home (SP interview)'
        3 = '3 Residential care not nursing home (FQ only)'
        4 = '4 Nursing home (SP interview)'
        5 = '5 Nursing home (FQ only)'
        6 = '6 Deceased'
        7 = '7 Residential care not nursing home in R1 and R4 (FQ only)'
        8 = '8 Nursing home in R1 and R4 (FQ only)' ;


VALUE QUARTILE
-9="-9 Missing"
-1="-1 Inapplicable";

VALUE SPPB
-9="-9 Missing"
-1="-1 Inapplicable";

    VALUE DCLCKSC
      0 = "0 Not recognizable as a clock"
      1 = "1 Severely distorted depiction of a clock"
      2 = "2 Moderately distorted depiction of a clock"
      3 = "3 Mildly distorted depiction of a clock"
      4 = "4 Reasonably accurate depiction of a clock"
      5 = "5 Accurate depiction of a clock (circular or square)"
    -7 = "-7 SP refused to draw clock"
    -8 = "-8 DK"
    -1 = "-1 Inapplicable"
    -2 = "-2 Proxy says cannot ask SP"
    -3 = "-3 Proxy says can ask SP but SP unable to answer"
    -4 = "-4 SP did not attempt to draw clock"
    -9 = "-9 Missing";

    VALUE DCLCKCL
      1 = '1 Very clear'
      2 = '2 Somewhat clear'
      3 = '3 Somewhat unclear'
      4 = '4 Very unclear'
      5 = '5 Blank'
    -7 = '-7 SP refused to draw clock'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -2 = '-2 Proxy says cannot ask SP'
    -3 = '-3 Proxy says can ask SP but SP unable to answer'
    -4 = '-4 SP did not attempt to draw clock'
    -9 = '-9 Missing';

VALUE RESULT
    -9='-9: MISSING'
    1='1: COMPLETED W RESULTS'
    2='2: COMPLETED MISSING RESULTS'
    3='3: ATTEMPTED W RESULTS'
    4='4: ATTEMPTED MISSING RESULTS'
    5='5: NOT ATTEMPTED SAFETY'
    6='6: NOT ATTEMPTED NOT SAFETY REASON'
    7='7: NO CHAIR/NO SPACE'
    9='9: NOT ATTEMPTED/MISSING';

    VALUE RESULT_SCH
    -9='-9: MISSING'
    1='1: COMPLETED W/OUT ARMS'
    2='2: COMPLETED W ARMS'
    3='3: ATTEMPTED W RESULTS'
    4='4: ATTEMPTED MISSING RESULTS'
    5='5: NOT ATTEMPTED SAFETY'
    6='6: NOT ATTEMPTED NOT SAFETY REASON'
    7='7: NO CHAIR/SAFETY REASON'
    8='8: NO CHAIR/NOT SAFETY REAS'
    9='9: NOT ATTEMPTED/MISSING'
    10='10: CH4=1 SINGLE CHAIR NOT COMPL';

    VALUE RESULT_RCH
    -9='-9: MISSING'
    1='1: COMPLETED W/OUT ARMS'
    2='2: COMPLETED MISSING RESULTS'
    3='3: ATTEMPTED W RESULTS'
    4='4: ATTEMPTED MISSING RESULTS'
    5='5: NOT ATTEMPTED SAFETY'
    6='6: NOT ATTEMPTED NOT SAFETY REASON'
    9='9: NO CHAIR OR NOT ATTEMPTED/MISSING';

    VALUE ZEROSCORE
    1="1: NOT ELIGIBLE DUE TO EXCLUSION CRITERIA"
    2="2: NOT ATTEMPTED FOR SAFETY REASON"
    3="3: ATTEMPTED CHAIR STANDS/NOT ATTEMPTED FOR SAFETY"
    4="4: ATTEMPTED"
    5="5: NEW WALKING EXCLUSION"
    9="9: NOT ASSIGNED A ZERO SCORE";

   VALUE D_LMLLOC
    1 = '1 Community'
    2 = '2 Residential Care'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

      VALUE D_LOCSP
       -7 = '-7 RF'
       -8 = '-8 DK'
       -1 = '-1 Inapplicable'
       -9 = '-9 Missing'
        1 = "1 Independent Living/Housing/Retirement"
        2 = "2 Assisted Living/Personal Care"
        3 = "3 Special Care, Memory or Alzheimer's Unit"
        4 = "4 Nursing Home"
        8 = "8 Not Reported" ;

        VALUE PA25FMT
    -1 = '-1 Inapplicable'
	-8 = '-8 DK'
    -9 = '-9 Missing'
    111= '111 Sleeping Napping'
    131= '131 Eating'
    132= '132 Going out to eat'
    199= '199 Other self care activities'
    211= '211 Work and work-related activities'
    221= '221 Other income generating activities'
    241= '241 Volunteering'
    299= '299 Other productive activities'
    321= '321 Shopping for non-durable goods'
    399= '399 Other shopping'
    411= '411 Food and drink preparation'
    434= '434 Outdoor Maintenance'
    439= '439 Household chores (cannot tell if indoor/outdoor)'
    441= '441 Animal and pet care'
    442= '442 Walking and exercising pets'
    449= '449 Other animal and pet care'
    451= '451 Vehicle maintenance and repair'
    471= '471 Financial management'
    499= '499 Other household activities'
    511= '511 Physical care and assistance to others'
    599= '599 Other physical care'
    611= '611 Socializing with others in person'
    612= '612 Socializing with others on the phone'
    616= '616 Socializing and communicating on the computer'
    621= '621 Watching TV and movies'
    631= '631 Doing puzzles or games not on computer or online'
    632= '632 Gambling not online or at a casino'
    636= '636 Doing puzzles or games on a computer or online'
    641= '641 Arts and crafts or hobbies'
    642= '642 Reading'
    643= '643 Writing'
    644= '644 Listening to music'
    646= '646 Computer or online leisure activities'
    651= '651 Smoking or other tobacco use'
    652= '652 Drinking alcohol'
    661= '661 Doing nothing/relaxing'
    669= '669 No activity'
    699= '699 Other non active leisure'
    711= '711 Playing sports'
    712= '712 Walking or jogging'
    713= '713 Other outdoor recreating activities'
    714= '714 Attending sporting events'
    715= '715 Other physical activity, exercise, yoga, swimming, working out, dancing'
    718= '718 Watching sporting events'
    721= '721 Attending arts  including plays and concerts'
    723= '723 Attending movies'
    724= '724 Attending casinos'
    737= '737 Travel for leisure'
    799= '799 Other active leisure'
    811= '811 Attending religious activities'
    812= '812 Other religious and spirtual activities'
    821= '821 Attending meetings or events'
    899= '899 Other organizational activity'
    991= '991 Other miscellaneous'
    992= '992 No favorite activity'
    997= '997 Refused'
    998= '998 Dont Know'
    999= '999 Not Codeable';

          VALUE OCC_CODE
1   ='1 Management Occupations: 0010-0430'
2   ='2 Business and Financial Operations Occupations:  0500-0950'
3   ='3 Computer and mathematical occupations:  1000-1240'
4   ='4 Architecture and Engineering Occupations:   1300-1560'
5   ='5 Life, Physical, and Social Science Occupations: 1600-1965'
6   ='6 Community and Social Service Occupations:   2000-2060'
7   ='7 Legal Occupations:  2100-2160'
8   ='8 Education, Training, and Library Occupations:   2200-2550'
9   ='9 Arts, Design, Entertainment, Sports, and Media Occupations: 2600-2960'
10  ='10 Healthcare Practitioners and Technical Occupations:    3000-3540'
11  ='11 Healthcare Support Occupations:    3600-3655'
12  ='12 Protective Service Occupations:    3700-3955'
13  ='13 Food Preparation and Serving Related Occupations:  4000-4160'
14  ='14 Building and Grounds Cleaning and Maintenance Occupations: 4200-4250'
15  ='15 Personal Care and Service Occupations: 4300-4650'
16  ='16 Sales and Related Occupations: 4700-4965'
17  ='17 Office and Administrative Support Occupations: 5000-5940'
18  ='18 Farming, Fishing, and Forestry Occupations:    6000-6130'
19  ='19 Construction and Extraction Occupations:   6200-6940'
20  ='20 Installation, Maintenance, and Repair Occupations: 7000-7630'
21  ='21 Production Occupations:    7700-8965'
22  ='22 Transportation and Material Moving Occupations:    9000-9750'
23  ='23 Military Specific Occupations: 9800-9830'
24  ='24 No current occ (Unemployed, no work in the last 5 years, never worked):  9920'
25 = '25 Blank field'
26 = '26 Code did not match'
94 = '94 Uncodable'
95 = '95 Never Worked Entire Life'
96 = '96 Homemaker/Raised Children'
-7 = '-7 RF'
-8 = '-8 DK'
-1 = '-1 Inapplicable'
-9 = '-9 Missing';

    Value fl_Dfac
1 = '1 Should have routed as facility but did not'
2 = '2 Routed as facility but determined not facility resident'
-1 = '-1 Inapplicable';
VALUE PE_RSLT
    -9='-9 Missing'
    -1 = '-1 Inapplicable'
    1='1 Completed'
    2='2 Attempted'
    3='3 Not attempted' ;
VALUE dosfacd /* FOR FQ2dosfacd  */
        -9= "-9 Missing"
       -8 = "-8 DK"
       -1 = "-1 INAPPLICABLE"
        1 = " 1 FREE STANDING NURSING HOME"
        2 = " 2 FREE STANDING ASSISTED LIVING FACILITY / RESIDENTIAL CARE FACILITY"
        3 = " 3 NURSING HOME AND ASSISTED LIVING FACILITY"
        4 = " 4 CONTINUING CARE RETIREMENT COMMUNITY (CCRC)"
        5 = " 5 ADULT FAMILY CARE HOME"
        6 = " 6 GROUP HOME"
        7 = " 7 BOARD AND CARE HOME / PERSONAL CARE HOME"
        8 = " 8 RETIREMENT COMMUNITY OR SENIOR HOUSING (NOT CCRC)"
        9 = " 9 INDEPENDENT LIVING"
       10 = " 10 ASSISTED AND INDEPENDENT/RETIREMENT (NO NURSING HOME)"
       11 = " 11 HOUSING (APT, CONDO, ETC.)";
        ;
    VALUE dosfaca /* FOR FQ2dosfaca */
        -9= "-9 Missing"
       -8 = "-8 DK"
       -1 = "-1 INAPPLICABLE"
        1 = " 1 INDEPENDENT LIVING / HOUSING / RETIREMENT "
        2 = " 2 ASSISTED LIVING / PERSONAL CARE"
        3 = " 3 SPECIAL CARE, MEMORY CARE, OR ALZHEIMER'S UNIT"
        4 = " 4 NURSING HOME"   ;

VALUE INAP_YN
     1 = ' 1 Yes'
     2 = ' 2 No'
    -1 = '-1 Inapplicable' ;
VALUE CENDIV /* RE1DCENSDIV - Updated for R2 - Re-Release */
    1 =  '1 Northeast Region: New England Division (ME, NH, VT, MA, RI, CT)'
    2 =  '2 Northeast Region: Middle Atlantic Division (NY, NJ, PA)'
    3 =  '3 Midwest Region: East North Central Division (OH, IN, IL, MI, WI)'
    4 =  '4 Midwest Region: West North Central Division (MN, IA, MO, ND, SD, NE, KS)'
    5 =  '5 South Region: South Atlantic Division (DE, MD, DC, VA, WV, NC, SC, GA, FL)'
    6 =  '6 South Region: East South Central Division (KY, TN, AL, MS)'
    7 =  '7 South Region: West South Central Division (AR, LA, OK, TX)'
    8 =  '8 West Region: Mountain Division (MT, ID, WY, CO, NM, AZ, UT, NV)'
    9 =  '9 West Region: Pacific Division (WA, OR, CA, AK, HI)'
    -9 = '-9 Missing';

    VALUE W000002W
      -7 = '-7 RF'
      -8 = '-8 DK'
      -1 = '-1 Inapplicable'
      -9 = '-9 Missing'
       1 = "1 MALE"
       2 = "2 FEMALE"  ;

    VALUE W000005W
     1 = ' 1 Yes'
     2 = ' 2 No'
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

    VALUE R1DRESID
	-1 = '-1 Inapplicable'
     1 = '1 Community '
     2 = '2 Residential Care Resident not nursing home (SP interview complete)'
     3 = '3 Residential Care Resident not nursing home (FQ only)'
     4 = '4 Nursing Home Resident';

  VALUE W200016W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 MEDICAID"
    2 = "2 MEDICARE"
    3 = "3 STATE PROGRAM"
    91 = "91 OTHER (SPECIFY)"   ;

    VALUE W200012W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 REGULAR"
    2 = "2 VARIED"  ;

  VALUE W200061W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 SEPARATION OR DIVORCE"
    2 = "2 DECEASED"
    3 = "3 MOVED ELSEWHERE"
    5 = "5 LAST INTERVIEW INFORMATION INCORRECT"
    8 = "8 OTHER REASON"   ;

  VALUE d2hrsmth
    -13= '-13 Deceased '
    -12= '-12 Zero days/wk'
    -11= '-11 Hours missing'
    -10= '-10 Days missing'
    -9 = ' -9 Days and hrs missing'
    -1 = ' -1 Inapplicable'
    -7 = ' -7 RF'
    -8 = ' -8 DK'
     0-<1  ='<1'
     1-<10 =' 1-<10'
    10-<20 ='10-<20'
    20-<30 ='20-<30'
    30-<40 ='30-<40'
    40-<60 ='40-<60'
    60-<120 ='60-<120'
    120-<180='120-<180'
    180-744='180-744 (24/7)'
     9999='9999 Not codeable, <1 hour/day' ;

  VALUE dhrsmth
    -11= '-11:hours missing'
    -10= '-10:days missing'
    -9 = '-9:days and hrs missing'
    -1 = '-1 Inapplicable'
    -7 = '-7 RF'
    -8 = '-8 DK'
     0-<1  ='<1'
     1-<10 =' 1-<10'
    10-<20 ='10-<20'
    20-<30 ='20-<30'
    30-<40 ='30-<40'
    40-<60 ='40-<60'
    60-<120 ='60-<120'
    120-<180='120-<180'
    180-744='180-744 (24/7)'
     9999='9999 Not codeable, <1 hour/day' ;

 Value dmissadd
-1='-1 Inapplicable'
 1='1 no flags and added at CL section'
 2='2 no flags and added at DT section'
 3='3 no flags and added at EW section'
 4='4 no flags and added at HA section'
 5='5 no flags and added at HO section'
 6='6 no flags and added at MC section'
 7='7 no flags and added at MO section'
 8='8 no flags and added at PA section'
 9='9 no flags and added at PE section'
10='10 no flags and added at SC section'
11='11 no flags and added at SN section';

Value d2mssadd
-1='-1 Inapplicable'
 0='0 no flags and added at undetermined section'
 1='1 no flags and added at CL section'
 2='2 no flags and added at DT section'
 3='3 no flags and added at EW section'
 4='4 no flags and added at HA section'
 5='5 no flags and added at HO section'
 6='6 no flags and added at MC section'
 7='7 no flags and added at MO section'
 8='8 no flags and added at PA section'
 9='9 no flags and added at PE section'
10='10 no flags and added at SC section'
11='11 no flags and added at SN section'
12='12 no flags and added at CS section'
13='13 no flags and added at HH section'
14='14 no flags and added at IS section';

Value dopage3c
 -9='-9 Missing'
 -8='-8 RF'
 -7='-7 DK'
 -1='-1 Inapplicable'
  1='1 UNDER 30'
  2='2 30-39'
  3='3 40-49'
  4='4 50-59'
  5='5 60-69'
  6='6 70-79'
  7='7 80-89'
  8='8 90 +';

 Value dopagect
-9='-9 Missing'
-8='-8 DK'
-7='-7 RF'
-1='-1 Inapplicable'
 1='1 UNDER 20'
 2='2 20-24'
 3='3 25-29'
 4='4 30-34'
 5='5 35-39'
 6='6 40-44'
 7='7 45-49'
 8='8 50-54'
 9='9 55-59'
10='10 60-64'
11='11 65-69'
12='12 70-74'
13='13 75-79'
14='14 80-84'
15='15 85-89'
16='16 90 +';


  VALUE W200008W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 UNDER 20"
    2 = "2 20-24"
    3 = "3 25-29"
    4 = "4 30-34"
    5 = "5 35-39"
    6 = "6 40-44"
    7 = "7 45-49"
    8 = "8 50-54"
    9 = "9 55-59"
    10 = "10 60-65"
    11 = "11 66-69"
    12 = "12 70-74"
    13 = "13 75-79"
    14 = "14 80-85"
    15 = "15 86-89"
    16 = "16 90-94"
    17 = "17 95-99"
    18 = "18 100 +"
  ;
    VALUE NumCigs
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing'
    999 = '999 SP smokes less than 1 cigarette / day';


  VALUE dlmlint
    1 = '1 Last month of life interview'
   -1 = '-1 Inapplicable'     ;

  VALUE d2intvra
     1 = '1 65 to 69'
     2 = '2 70 to 74'
     3 = '3 75 to 79'
     4 = '4 80 to 84'
     5 = '5 85 to 89'
     6 = '6 90+'
     -7 = '-7 RF'
     -8 = '-8 DK'
     -1 = '-1 Inapplicable'
     -9 = '-9 Missing'     ;

  VALUE dad8dem
    1 = '1 DEMENTIA RESPONSE TO ANY AD8 ITEMS IN PRIOR ROUNDS'
   -1 = '-1 Inapplicable'    ;

  VALUE dwrdinon
  1 = '1 No words remembered'
   -1 = '-1 Inapplicable'
     -9 = '-9 Missing'     ;

  VALUE dwrdirre
    1 = '1 Refused word recall task'
   -1 = '-1 Inapplicable'
      -9 = '-9 Missing'     ;

 VALUE A0001AB
      1 = "1 AM"
      2 = "2 PM"
     -1 = '-1 Inapplicable'
     -9 = '-9 Missing';

 VALUE A0002WA
      1 = "1 Yes, there is space to set up the walking course"
      2 = "2 No, there is not space to set up the walking course"
     -1 = '-1 Inapplicable'
     -9 = '-9 Missing';

 VALUE A0004WA
      1 = "1 None"
      2 = "2 Cane"
      3 = "3 Walker or rollator"
      9 = "9 Other, specify"
     -1 = '-1 Inapplicable'
     -7 = '-7 RF'
     -8 = '-8 DK'
     -9 = '-9 Missing';

 VALUE A0004CH
      1 = "1 No, chair stand not completed"
      2 = "2 Yes, chair stand completed"
     -1 = '-1 Inapplicable'
     -9 = '-9 Missing';

 VALUE A0008CH
      1 = "1 With arms"
      2 = "2 Without arms"
     -1 = '-1 Inapplicable'
     -9 = '-9 Missing';

 VALUE A0014CH
      1 = "1 1 Chair stand completed"
      2 = "2 2 Chair stands completed"
      3 = "3 3 Chair stands completed"
      4 = "4 4 Chair stands completed"
     -1 = '-1 Inapplicable'
     -9 = '-9 Missing';

VALUE BA1SS
    1 = '1 Eligible and recorded result for SxS Balance'
    2 = '2 Eligible and no recorded result for SxS Balance'
    4 = '4 Not Eligible due to exclusion criteria'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

VALUE BA1STAN
    1 = '1 Eligible and recorded result for Semi Tandem Balance'
    2 = '2 Eligible and no recorded result for Semi Tandem Balance'
    3 = '3 Not administered because did not complete prior balance test'
    4 = '4 Not Eligible due to exclusion criteria'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

VALUE BA1TAN
    1 = '1 Eligible and recorded result for full tandem balance'
    2 = '2 Eligible and no recorded result for full tandem balance'
    3 = '3 Not administered because did not complete prior balance tests'
    4 = '4 Not Eligible due to exclusion criteria'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

VALUE BA1OP
    1 = '1 Eligible and recorded result for one leg eyes open balance'
    2 = '2 Eligible and no recorded result for one leg eyes open balance'
    3 = '3 Not administered because did not complete prior balance tests'
    4 = '4 Not Eligible due to exclusion criteria'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

VALUE BA1CL
    1 = '1 Eligible and recorded result for one leg eyes closed balance'
    2 = '2 Eligible and no recorded result for one leg eyes closed balance'
    3 = '3 Not administered because did not complete prior balance tests'
    4 = '4 Not Eligible due to exclusion criteria'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

VALUE WA1WLK
    1 = '1 Eligible and recorded result for walking course'
    2 = '2 Eligible and no recorded result for walking course'
    4 = '4 Not Eligible due to exclusion criteria'
    5 = '5 Not Eligible on exclusion criteria but recorded result (SP changed mind)'
    -1 = '-1 Inapplicable '
    -9 = '-9 Missing';

VALUE CH1SCH
    1 = '1 Eligible and recorded result for single chair stand'
    2 = '2 Eligible and no recorded result for single chair stand'
    4 = '4 Not Eligible due to exclusion criteria'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

VALUE CH1RSH
    1 = '1 Eligible and recorded result for repeated chair stand'
    2 = '2 Eligible and no recorded result for repeated chair stand'
    3 = '3 Not administered because did not complete single chair stand w/o arms'
    4 = '4 Not Eligible due to exclusion criteria'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

VALUE GR1GRIP
    1 = '1 Eligible and recorded result for grip strength'
    2 = '2 Eligible and no recorded result for grip strength'
    4 = '4 Not Eligible due to exclusion criteria'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

VALUE WC1WAIST
    1 = '1 Eligible and recorded result for waist circumference'
    2 = '2 Eligible and no recorded result for waist circumference'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

VALUE PK1PEAK
    1 = '1 Eligible and recorded result for peak air flow'
    2 = '2 Eligible and no recorded result for peak air flow'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

 VALUE RGT_LFT
   1 = '1 Right'
   2 = '2 Left'
  -1 = '-1 Inapplicable'
  -9 = '-9 Missing';

 VALUE PERSON
    1 = '1 Interviewer'
    2 = '2 Sample person'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing';

 VALUE STAND
     1 = '1 Standing'
     2 = '2 Sitting'
     3 = '3 Lying down'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';

 VALUE EFFORT
      1 = '1 Full effort'
      2 = '2 Less effort for health reason'
      3 = '3 Less effort for other reason'
     -1 = '-1 Inapplicable'
     -9 = '-9 Missing';
    VALUE WORDREC
        1 = ' 1 LIST 1'
        2 = ' 2 LIST 2'
        3 = ' 3 LIST 3'
       -1 = '-1 Inapplicable '
       -9 = '-9 Missing';
    VALUE WORDRE_N
        -1 = '-1 Inapplicable'
        -2 = '-2 Proxy says cannot ask SP'
        -3 = '-3 Proxy says can ask SP but SP unable to answer'
        -7 = '-7 SP refused activity'
        -9 = '-9 Missing';


		VALUE SP30051W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 EXCELLENT"
    2 = "2 VERY GOOD"
    3 = "3 GOOD"
    4 = "4 FAIR"
    5 = "5 POOR"
    6 = "6 DOES NOT APPLY/NO CARE IN LAST MONTH OF LIFE"
  ;
    VALUE SP3019aW
       -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 JANUARY"
    2 = "2 FEBRUARY"
    3 = "3 MARCH"
    4 = "4 APRIL"
    5 = "5 MAY"
    6 = "6 JUNE"
    7 = "7 JULY"
    8 = "8 AUGUST"
    9 = "9 SEPTEMBER"
    10 = "10 OCTOBER"
    11 = "11 NOVEMBER"
    12 = "12 DECEMBER"
    90 = "90 LAST INTERVIEW INFORMATION INCORRECT"
  ;
  VALUE RACEHISP
        1 = ' 1 White, non-hispanic'
        2 = ' 2 Black, non-hispanic'
        3 = ' 3 Other (Am Indian/Asian/Native Hawaiian/Pacific Islander/other specify), non-Hispanic'
        4 = ' 4 Hispanic'
        5 = ' 5 More than one DKRF primary'
        6 = ' 6 DKRF'
       -9 = '-9 Missing';

    VALUE SPPB_MIS
       -7 = '-7 RF'
   -8 = '-8 DK'
   -9 = '-9 Missing'
    -1="-1 Inapplicable"
    1="1 Proxy interview"
    2="2 Missing walk and repeat chair and balance"
    3="3 Missing walk and repeat chair"
    4="4 Missing walk and balance"
    5="5 Missing repeat chair and balance"
    6="6 Missing walk"
    7="7 Missing repeat chair"
    8="8 Missing balance"
    9="9 No space"
    10="10 No chair"
    11="11 No space walk and no chair"
    12="12 No space walk and non-safety missing"
    13="13 No chair and non-safety missing"
    14="14 Non-safety walk"
    15="15 Non-safety chair"
    16="16 Non-safety balance"
    17="17 Non-safety walk and chair"
    18="18 Non-safety walk and balance"
    19="19 Non-safety chair and balance"
    20="20 Non-safety walk and chair and balance";

    VALUE QUARTILES
-9="-9 Missing"
-1="-1 Inapplicable"
;
  VALUE SP30025W
       -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 FREE-STANDING (DETACHED) SINGLE HOUSE"
    2 = "2 SINGLE HOUSE BUT ATTACHED TO OTHERS (ROW HOUSE, TOWNHOUSE, DUPLEX, TRIPLEX, OR TRIPLE DECKER)"
    3 = "3 MOBILE HOME OR TRAILER"
    4 = "4 MULTI-UNIT (2+) BUILDING"
    91 = "91 OTHER (SPECIFY)"
  ;
    VALUE SP30046W
        -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
     1 = "1 AT SP'S HOME"
      2 = "2 IN A HOSPITAL"
      3 = "3 IN A NURSING HOME"
      4 = "4 IN A HOSPICE RESIDENCE"
      5 = "5 AT SOMEONE ELSE'S HOME"
      91 = "91 SOMEWHERE ELSE (SPECIFY)"
  ;
    VALUE SP30076W
       -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
      1 = "1 YES"
      2 = "2 NO"
      7 = "7 YES, DOESNT KNOW HOW TO USE"
  ;
    VALUE W300151W
     -7 = '-7 RF'
     -8 = '-8 DK'
     -1 = '-1 Inapplicable'
     -9 = '-9 Missing'
      1 = "1 VERY GOOD"
      2 = "2 GOOD"
      3 = "3 FAIR"
      4 = "4 POOR"
    5 = "5 VERY POOR"  ;

      VALUE SP30076H
       -7 = '-7 RF'
       -8 = '-8 DK'
       -1 = '-1 Inapplicable'
       -9 = '-9 Missing'
    95 = "95 NO USUAL NUMBER OF HOURS OR DIFFERENT FROM DAY TO DAY"  ;
      VALUE SP30076G
       -7 = '-7 RF'
       -8 = '-8 DK'
       -1 = '-1 Inapplicable'
       -9 = '-9 Missing'
    95 = "95 NO USUAL TIME OR DIFFERENT FROM DAY TO DAY"  ;
          VALUE SP30076I
           -7 = '-7 RF'
           -8 = '-8 DK'
           -1 = '-1 Inapplicable'
           -9 = '-9 Missing'
        95 = "95 NO USUAL NUMBER OF HOURS OR DIFFERENT FROM NIGHT TO NIGHT"  ;
          VALUE SP30076J
           -7 = '-7 RF'
           -8 = '-8 DK'
           -1 = '-1 Inapplicable'
           -9 = '-9 Missing'
        95 = "95 NO USUAL TIME OR DIFFERENT FROM NIGHT TO NIGHT"  ;
          VALUE SP30076K
           -7 = '-7 RF'
           -8 = '-8 DK'
           -1 = '-1 Inapplicable'
           -9 = '-9 Missing'
		   0 = "0 LESS THAN AN HOUR"
        90 = "90 FELL ASLEEP RIGHT AWAY"  
        95 = "95 NO USUAL AMOUNT OF TIME TO FALL ASLEEP OR DIFFERENT FROM NIGHT TO NIGHT"  ;
          VALUE SP30155W
           -7 = '-7 RF'
           -8 = '-8 DK'
           -1 = '-1 Inapplicable'
           -9 = '-9 Missing'
            1 = "1 NAPS PLANNED"
            2 = "2 FELL ASLEEP WITHOUT MEANING TO"
            3 = "3 BOTH (SOME PLANNED/SOME NOT)"  ;
  VALUE SP30120W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 OFTEN"
    2 = "2 SOMETIMES"
    3 = "3 RARELY"
    4 = "4 NEVER"  ;
Value HOURSF
 -13='-13 SP deceased/section not administered'
 -12='-12 Valid skip/staff'
 -11='-11 Hours missing'
 -10='-10 Days missing'
  -9='-9 Days and hrs missing'
  -1='-1 Inapplicable'
 0-  1='0-<1'
 1.01- 10='1-<10'
10.01- 20='10-<20'
20.01- 30='20-<30'
30.01-40='30-<40'
40.01-60='40-<60'
60.01-120='60-<120'
120.01-180='120-<180'
180.01-744='180-744 (24/7)'
9999='9999 Not codeable, <1 hour/day';
  VALUE SP30120W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 OFTEN"
    2 = "2 SOMETIMES"
    3 = "3 RARELY"
    4 = "4 NEVER"
  ;
  VALUE SP30118W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 A LOT"
    2 = "2 SOME"
    3 = "3 A LITTLE"
    4 = "4 NOT AT ALL"  ;
  VALUE SP30141W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "less than $27,600,"
    2 = "$27,600-$41,999,"
    3 = "$42,000-$63,999,"
    4 = "$64,000-$107,999, or"
    5 = "$108,000 or more?"  ;
  VALUE SP30142W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "less than $14,000,"
    2 = "$14,000-$21,999,"
    3 = "$22,000-$35,999,"
    4 = "$36,000-$48,999, or"
    5 = "$49,000 or more?"  ;
  VALUE INVENT
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
		104="104-Arthritis"
		107="107-Lung Disease"
		109="109-Dementia or Alzheimer's disease"
		110="110-Cancer"
		113="113-Other serious disease, illness, health problem"
		114="114-Knee surgery/problem"
		115="115-Hip repair or replacement/problem"
		117="117-Back or Spine Surgery/problem"
		121="121-Sleep Problems"
		201="201-Hearing problems"
		202="202-Sight problems"
		205="205-Pain"
		301="301-Breathing problems"
		302="302-Upper body strength movement"
		303="303-Lower body strength movement"
		304="304-Low energy"
		305="305-Balance or coordination problems"
		306="306-Walking distances"
		307="307-Climbing stairs"
		308="308-Lifting and carrying items"
		309="309-Kneeling"
		310="310-Bending"
		311="311-Reaching"
		312="312-Opening Jars"
		313="313-Grasping"
		401="401-Memory"
		501="501-Getting out of bed"
		502="502-Getting around inside"
		503="503-Getting outside"
		504="504-Travel/transportation"
		601="601-Eating"
		602="602-Washing"
		603="603-Toileting"
		604="604-Dressing"
		605="605-Grooming"
		701="701-Laundry"
		702="702-Shopping"
		703="703-Cooking"
		705="705-Money matters"
		706="706-Indoor cleaning and maintenance"
		707="707-Outdoor cleaning and maintenance"
		801="801-Medications"
		802="802-Doctor visits"
		804="804-Other medical self-care"
		1211="1211-Working"
		1442="1442-Walking/exercising pets"
		1451="1451-Vehicle repair and maintenance"
		1461="1461-Appliance tool, and toy use, set-up, repair, & maintenance"
		1462="1462-Computer use, set-up, repair, maintenance, and education"
		1473="1473-Household organization"
		1512="1512-Looking after someone else"
		1611="1611-Socializing and communicating with others-in person"
		1612="1612-Socializing and communication with others by talking on telephone"
		1613="1613-Attending or hosting party, wedding or social occasions"
		1614="1614-Reading and sorting through the mail"
		1621="1621-Watch television and movies"
		1631="1631-Games & puzzles"
		1641="1641-Arts and crafts, collecting, and hobbies, making music"
		1642="1642-Reading"
		1643="1642-Writing (personal, not on computer)"
		1644="1644-Listening to recorded music or radio"
		1711="1711-Playing/practicing sports or taking physical activity class/lessons"
		1712="1712-Walking/jogging for exercise or pleasure or working out"
		1713="1713-Other outdoor recreation activities"
		1813="1813-Religious & spiritual volunteer activities"
		1901="1901-Other, no existing code"
		1998="1998-Don't know"
		1999="1999-Refused/blank";
VALUE W500058W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
	1 = "1 MONTHS"
    2 = "2 YEARS"  ;
VALUE W500103W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'    
	1 = "1 YES, A YEAR OR MORE"
    2 = "2 NO, LESS THAN A YEAR"  ;
  VALUE W500105W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'    
	1 = "1 MONTH AND YEAR"
    2 = "2 NUMBER OF MONTHS AGO"
    3 = "3 NUMBER OF YEARS AGO"
    4 = "4 AGE WHEN LAST DROVE"
    7 = "7 NEVER DROVE"  ;
VALUE W500123W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'    
	1 = "1 STILL FAVORITE ACTIVITY"
    2 = "2 HAS A NEW FAVORITE ACTIVITY"
    95 = "95 NO FAVORITE ACTIVITY"   ;
VALUE W500124W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'    
	1 = "1 LESS THAN 1 MONTH"
    2 = "2 1 TO 3 MONTHS"
    3 = "3 4 TO 5 MONTHS"
    4 = "4 6 OR MORE MONTHS" ;
  VALUE W500125W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'    
    1 = "1 LESS THAN 1 WEEK"
    2 = "2 1 TO 2 WEEKS"
    3 = "3 3 TO 4 WEEKS"  ;
  VALUE W500126W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'    
	1 = "1 A FRACTURE, SPRAIN, OR INJURY"
    2 = "2 A HIP, KNEE, OR OTHER JOINT REPLACEMENT"
    3 = "3 ANOTHER MUSCULOSKELETAL CONDITION"
    4 = "4 A STROKE OR TIA"
    5 = "5 A HEART ATTACK"
    6 = "6 ANOTHER HEART CONDITION OR VASCULAR DISEASE"
    7 = "7 A BREATHING CONDITION"
    8 = "8 A NEUROLOGICAL CONDITION LIKE MS OR PARKINSONS"
    9 = "9 CANCER"
    94 = "94 ANOTHER CONDITION (SPECIFY)"
    95 = "95 NO MEDICAL CONDITION (IF VOLUNTEERED)" ;
  VALUE W500128W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'    
	1 = "1 DIFFICULTY CHEWING OR SWALLOWING"
    2 = "2 DIFFICULTY SPEAKING OR BEING UNDERSTOOD"
    3 = "3 PAIN LEVEL"
    4 = "4 PROBLEM WITH BREATHING"
    5 = "5 PROBLEM WITH STRENGTH (MUSCLE WEAKNESS)"
    6 = "6 PROBLEM WITH MOVEMENT (RANGE OF MOTION)"
    7 = "7 LOW ENERGY LEVEL"
    8 = "8 PROBLEM WITH BALANCE OR COORDINATION"
    9 = "9 PROBLEM WITH FALLS"
    10 = "10 PROBLEM WITH MEMORY"
    95 = "95 NONE OF THESE PROBLEMS"  ;
  VALUE W500131W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'       
	1 = "1 AS AN OVERNIGHT PATIENT IN A HOSPITAL, NURSING HOME OR REHAD FACILITY"
    2 = "2 AT AN OUTPATIENT CENTER, CLINIC, DRs OR THERAPISTs OFFICE"
    3 = "3 HOME"
    4 = "4 SOMEWHERE ELSE"  ;
  VALUE W500132W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'  
	1 = "1 IMPROVED"
    2 = "2 GOT WORSE"
    3 = "3 STAYED ABOUT THE SAME"
    4 = "4 VARIED/UP AND DOWN (IF VOLUNTEERED)"  ;
 VALUE W500133W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 A LOT"
    2 = "2 SOMEWHAT"
    3 = "3 A LITTLE"  ;

  VALUE W500137W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
	1 = "1 WELL OFF"
    2 = "2 ABOVE AVERAGE"
    3 = "3 AVERAGE"
    4 = "4 BELOW AVERAGE"
    5 = "5 POOR"  ;
VALUE W500010W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
	1 = "1 MOTHER ONLY"
    2 = "2 FATHER ONLY"
    3 = "3 ANOTHER RELATIVE"
    4 = "4 NON-RELATIVES"
    5 = "5 VARIED/MOVED AROUND"  ;
  VALUE W500142W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 VERY WELL"
    2 = "2 WELL"
    3 = "3 NOT WELL"
    4 = "4 NOT AT ALL"  ;
  VALUE W500147W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
	1 = "1 NUMBER OF YEARS"
    2 = "2 AGE"  ;
  VALUE W500150W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
	1 = "1 ENTER PAYCHECK AMOUNT"
    2 = "2 ENTER PAY PER HOUR"
    3 = "3 ENTER PAY PER DAY"  ;
  VALUE W500151W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
	1 = "1 ENTER OCCUPATION"
    2 = "2 NEVER WORKED ENTIRE LIFE"
    3 = "3 HOMEMAKER/RAISED CHILDREN/WORKED IN THE HOME"  ;
  VALUE W500152W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
	1 = "1 SAME KIND OF WORK"
    2 = "2 SOMETHING DIFFERENT"  ;
  VALUE W500160W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
	1 = "1 MAIL"
    2 = "2 DIRECT DEPOSIT"
    3 = "3 PREPAID CARD"  ;
  VALUE W500165W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 ENTER COMBINED AMOUNT"
    2 = "2 ENTER SP AND SPOUSE/PARTNER AMOUNTS SEPARATELY"  ;
  VALUE W500166W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $1,300"
    2 = "2 $1,300 TO LESS THAN $1,700"
    3 = "3 $1,700 TO LESS THAN $2,200"
    4 = "4 $2,200 TO LESS THAN $2,600"
    5 = "5 $2,600 OR MORE"  ;
  VALUE W500167W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
	1 = "1 LESS THAN $700"
    2 = "2 $700 TO LESS THAN $1,000"
    3 = "3 $1,000 TO LESS THAN $1,300"
    4 = "4 $1,300 TO LESS THAN $1,600"
    5 = "5 $1,600 OR MORE"  ;
  VALUE W500168W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $300"
    2 = "2 $300 TO LESS THAN $700"
    3 = "3 $700 TO LESS THAN $1,000"
    4 = "4 $1,000 OR MORE"   ;
  VALUE W500169W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
	1 = "1 LESS THAN $100"
    2 = "2 $100 TO LESS THAN $200"
    3 = "3 $200 TO LESS THAN $400"
    4 = "4 $400 TO LESS THAN $700"
    5 = "5 $700 OR MORE"  ;
  VALUE W500170W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $1,000"
    2 = "2 $1,000 TO LESS THAN $1,400"
    3 = "3 $1,400 TO LESS THAN $1,800"
    4 = "4 $1,800 TO LESS THAN $2,200"
    5 = "5 $2,200 OR MORE"  ;
  VALUE W500171W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $500"
    2 = "2 $500 TO LESS THAN $700"
    3 = "3 $700 TO LESS THAN $900"
    4 = "4 $900 TO LESS THAN $1,100"
    5 = "5 $1,100 OR MORE"  ;
  VALUE W500172W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $600"
    2 = "2 $600 TO LESS THAN $1,300"
    3 = "3 $1,300 TO LESS THAN $2,100"
    4 = "4 $2,100 TO LESS THAN $5,900"
    5 = "5 $5,900 OR MORE"  ;
  VALUE W500173W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $400"
    2 = "2 $400 TO LESS THAN $900"
    3 = "3 $900 TO LESS THAN $1,600"
    4 = "4 $1,600 TO LESS THAN $3,800"
    5 = "5 $3,800 OR MORE"  ;
  VALUE W500174W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $34,000"
    2 = "2 $34,000 TO LESS THAN $82,000"
    3 = "3 $82,000 TO LESS THAN $175,000"
    4 = "4 $175,000 TO LESS THAN $413,000"
    5 = "5 $413,000 OR MORE"   ;
  VALUE W500175W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $20,000"
    2 = "2 $20,000 TO LESS THAN $47,000"
    3 = "3 $47,000 TO LESS THAN $92,000"
    4 = "4 $92,000 TO LESS THAN $218,000"
    5 = "5 $218,000 OR MORE"   ;
  VALUE W500176W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $200"
    2 = "2 $200 TO LESS THAN $500"
    3 = "3 $500 TO LESS THAN $1,000"
    4 = "4 $1,000 TO LESS THAN $2,500"
    5 = "5 $2,500 OR MORE"  ;
  VALUE W500177W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $100"
    2 = "2 $100 TO LESS THAN $300"
    3 = "3 $300 TO LESS THAN $700"
    4 = "4 $700 TO LESS THAN $1,700"
    5 = "5 $1,700 OR MORE"  ;
  VALUE W500178W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $2,400"
    2 = "2 $2,400 TO LESS THAN $6,000"
    3 = "3 $6,000 TO LESS THAN $12,000"
    4 = "4 $12,000 TO LESS THAN $30,000"
    5 = "5 $30,000 OR MORE"  ;
  VALUE W500179W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $1,200"
    2 = "2 $1,200 TO LESS THAN $3,600"
    3 = "3 $3,600 TO LESS THAN $8,400"
    4 = "4 $8,400 TO LESS THAN $20,400"
    5 = "5 $20,400 OR MORE"  ;
  VALUE W500180W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $9,000"
    2 = "2 $9,000 TO LESS THAN $18,000"
    3 = "3 $18,000 TO LESS THAN $93,000"
    4 = "4 $93,000 TO LESS THAN $350,000"
    5 = "5 $350,000 OR MORE"  ;
  VALUE W500181W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $600"
    2 = "2 $600 TO LESS THAN $5,000"
    3 = "3 $5,000 TO LESS THAN $16,000"
    4 = "4 $16,000 TO LESS THAN $62,000"
    5 = "5 $62,000 OR MORE"  ;
  VALUE W500182W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $8,000"
    2 = "2 $8,000 TO LESS THAN $62,000"
    3 = "3 $62,000 TO LESS THAN $192,000"
    4 = "4 $192,000 TO LESS THAN $213,000"
    5 = "5 $213,000 OR MORE"  ;
  VALUE W500183W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $300"
    2 = "2 $300 TO LESS THAN $2,500"
    3 = "3 $2,500 TO LESS THAN $8,000"
    4 = "4 $8,000 TO LESS THAN $37,000"
    5 = "5 $37,000 OR MORE"  ;
  VALUE W500184W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $11,000"
    2 = "2 $11,000 TO LESS THAN $25,000"
    3 = "3 $25,000 TO LESS THAN $50,000"
    4 = "4 $50,000 TO LESS THAN $108,000"
    5 = "5 $108,000 OR MORE"  ;
  VALUE W500185W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $2,000"
    2 = "2 $2,000 TO LESS THAN $7,000"
    3 = "3 $7,000 TO LESS THAN $17,000"
    4 = "4 $17,000 TO LESS THAN $57,000"
    5 = "5 $57,000 OR MORE"  ;
  VALUE W500186W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $8,000"
    2 = "2 $8,000 TO LESS THAN $13,000"
    3 = "3 $13,000 TO LESS THAN $28,000"
    4 = "4 $28,000 TO LESS THAN $54,000"
    5 = "5 $54,000 OR MORE"  ;
  VALUE W500187W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $500"
    2 = "2 $500 TO LESS THAN $1,900"
    3 = "3 $1,900 TO LESS THAN $5,000"
    4 = "4 $5,000 TO LESS THAN $20,000"
    5 = "5 $20,000 OR MORE"  ;
  VALUE W500188W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $200"
    2 = "2 $200 TO LESS THAN $1,000"
    3 = "3 $1,000 TO LESS THAN $4,000"
    4 = "4 $4,000 TO LESS THAN $16,000"
    5 = "5 $16,000 OR MORE"  ;
  VALUE W500189W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $400"
    2 = "2 $400 TO LESS THAN $1,000"
    3 = "3 $1,000 TO LESS THAN $2,000"
    4 = "4 $2,000 TO LESS THAN $11,000"
    5 = "5 $11,000 OR MORE"  ;
  VALUE W500190W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $30,000"
    2 = "2 $30,000 TO LESS THAN $101,000"
    3 = "3 $101,000 TO LESS THAN $247,000"
    4 = "4 $247,000 TO LESS THAN $703,000"
    5 = "5 $703,000 OR MORE"  ;
  VALUE W500191W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $18,000"
    2 = "2 $18,000 TO LESS THAN $68,000"
    3 = "3 $68,000 TO LESS THAN $122,000"
    4 = "4 $122,000 TO LESS THAN $293,000"
    5 = "5 $293,000 OR MORE"  ;
  VALUE W500192W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $3,600"
    2 = "2 $3,600 TO LESS THAN $12,000"
    3 = "3 $12,000 TO LESS THAN $25,000"
    4 = "4 $25,000 TO LESS THAN $64,000"
    5 = "5 $64,000 OR MORE"  ;
  VALUE W500193W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $3,600"
    2 = "2 $3,600 TO LESS THAN $7,200"
    3 = "3 $7,200 TO LESS THAN $14,000"
    4 = "4 $14,000 TO LESS THAN $38,000"
    5 = "5 $38,000 OR MORE"  ;
  VALUE W500194W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $30,000"
    2 = "2 $30,000 TO LESS THAN $43,000"
    3 = "3 $43,000 TO LESS THAN $66,000"
    4 = "4 $66,000 TO LESS THAN $109,000"
    5 = "5 $109,000 OR MORE"  ;
  VALUE W500195W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $18,000"
    2 = "2 $18,000 TO LESS THAN $22,000"
    3 = "3 $22,000 TO LESS THAN $36,000"
    4 = "4 $36,000 TO LESS THAN $56,000"
    5 = "5 $56,000 OR MORE" ;
  VALUE W500209W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO"
    3 = "3 CANT DO - DONT DO"  ;
  VALUE W500196W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $2,500"
    2 = "2 $2,500 TO LESS THAN $5,000"
    3 = "3 $5,000 TO LESS THAN $10,000"
    4 = "4 $10,000 TO LESS THAN $20,000"
    5 = "5 $20,000 TO LESS THAN $50,000"
    6 = "6 $50,000 OR MORE"  ;
  VALUE dage2us
	0 = "0 Less than age 1"
	997 = "997 Born in US"
    -9 ="-9 Missing"
	-8 = "-8 DK"
    -7 = "-7 RF"
    -1 = "-1 Inapplicable";
  VALUE locsp
     -9 ="-9 Missing"
    -8 ="-8 DK"
    -7 ="-7 RF"
    -1 ="-1 Inapplicable"
    1 = "1 Independent Living"
    2 = "2 Assisted Living"
    3 = "3 Special Care Unit"
    4 = "4 Nursing Home"
    8 = "8 Not Reported" ;

    VALUE resid
   -9 = '-9 Missing'
        -8 = "-8 DK"
        -7 = "-7 RF"
        -1 = "-1 Inapplicable"
        1 = "Community"
        2 = "Residential care not nursing home (SP interview)"
        3 = "Residential care not nursing home (FQ only)"
        4 = "Nursing home (SP interview)"
        5 = "Nursing home (FQ only)"
        6 = "Deceased"
        7 = "Residential care not nursing home in R1 and R2 (FQ only)"
        8 = "Nursing home in R1 and R2 (FQ only)";

    VALUE  residlml
        1 = "1 Community"
        2 = "2 Residential care"
        -1 = "-1 Inapplicable"
   -9 = '-9 Missing';
		
  VALUE SP50139W
    1 = "1 White/Caucasian"
    2 = "2 Black/African American"
    3 = "3 Other"
      -7 = '-7 RF'
      -8 = '-8 DK'  
   -9 = '-9 Missing';

  VALUE Locat15w	 
	  1= "1 Lives in same City and State as at age 15"
	  2= "2 Lives in same state but different City (or DKRF city) as age 15"
	  3= "3 Does not live in same State as age 15"
      -1= "-1 Inapplicable" 
      -7 = '-7 RF'
      -8 = '-8 DK'  
   	  -9 = '-9 Missing';
  Value  dresnew
	 1 = "1 same residence as last int"
	 2 = "2 new residence since last int"
	-1= "-1 Inapplicable" 
    -7 = '-7 RF'
    -8 = '-8 DK'  
    -9 = '-9 Missing';

   Value dcontnew
	 1 = "1 Continuing sample from R1"
	 2 = "2 New sample in R5" 
	-1= "-1 Inapplicable" 
    -7 = '-7 RF'
    -8 = '-8 DK'  
    -9 = '-9 Missing';

     VALUE DMDDEVYR
      1 = ' 1 No Mobility device use in last year/since last interview'
      2 = ' 2 Mobility device use in last year/since last interview'
     -1 = '-1 Inapplicable '
     -7  = '-7 RF'
     -8  = '-8 DK'
     -9 = '-9 Missing';

    VALUE DMDEVST
     0 = '0 less than 1 month of mobility device use'
     1 = '1 month of mobility device use'
     2 = '2 months of mobility device use'
     3 = '3 months of mobility device use'
     4 = '4 months of mobility device use'
     5 = '5 months of mobility device use'
     6 = '6 months of mobility device use'
     7 = '7 months of mobility device use'
     8 = '8 months of mobility device use'
     9 = '9 months of mobility device use'
    10 = '10 months of mobility device use'
    11 = '11 months of mobility device use'
    -7 = '-7 used last month but RF number of months of use in year'
    -8 = '-8 used last month but DK number of months of use in year'
    -1 = '-1 Inapplicable '
     -2 = '-2 Not asked of continuing sample';

     VALUE DMDEVEND
	 0 = '0 Between 11 and 12 months since device use ended'
     1 = '1 month since mobility device use ended'
     2 = '2 months since mobility device use ended'
     3 = '3 months since mobility device use ended'
     4 = '4 months since mobility device use ended'
     5 = '5 months since mobility device use ended'
     6 = '6 months since mobility device use ended'
     7 = '7 months since mobility device use ended'
     8 = '8 months since mobility device use ended'
     9 = '9 months since mobility device use ended'
    10 = '10 months since mobility device use ended'
    11 = '11 months since mobility device use ended'
    -7 = '-7 no use last month and RF number of months since device use ended'
    -8 = '-8 no use last month and DK number of months since device use ended'
    -1 = '-1 Inapplicable '
	-2 = '-2 Not asked of continuing sample' ;
     VALUE DMDHLPYR
     1 = " 1 No mobility help in last year/since last interview"
     2 = " 2 Mobility help in last year/since last interview"
    -7 = " -7 RF"
    -8 = " -8 DK"
    -1 = " -1 Inapplicable "
	 	-2 = '-2 Not asked of continuing sample' ;

     VALUE DMDHLPST
      0 = '0 less than 1 month of help'
      1 = '1 month of help'
      2 = '2 months of help'
      3 = '3 months of help'
      4 = '4 months of help'
      5 = '5 months of help'
      6 = '6 months of help'
      7 = '7 months of help'
      8 = '8 months of help'
      9 = '9 months of help'
     10 = '10 months of help'
     11 = '11 months of help'
     -7 = '-7 help last month but RF number of months of help in year'
     -8 = '-8 help last month but DK number of months of help in year'
    -1 = " -1 Inapplicable "
    -2 = " -2 Not asked of continuing sample ";
     VALUE DMDHLPEN
      0 = '0 less than 1 month since help ended'
      1 = '1 month since help ended'
      2 = '2 months since help ended'
      3 = '3 months since help ended'
      4 = '4 months since help ended'
      5 = '5 months since help ended'
      6 = '6 months since help ended'
      7 = '7 months since help ended'
      8 = '8 months since help ended'
      9 = '9 months since help ended'
     10 = '10 months since help ended'
     11 = '11 months since help ended'
     -7 = '-7 no help last month and RF number of months since help ended'
     -8 = '-8 no help last month and DK number of months since help ended'
     -1 = '-1 Inapplicable '
    -2 = '-2 Not asked of continuing sample';
    VALUE DMHLPYRS
     0   = '0 none or less than 1 year'
     997 = '997 since birth'
     -7  = '-7 RF'
     -8  = '-8 DK'
     -1  = '-1 Inapplicable '
     -2 = '-2 Not asked of continuing sample'
    -9  = '-9 Missing';
    VALUE DSDHLPYR
    1 = ' 1 No self care help in last year/since last interview'
    2 = ' 2 Self care help in last year/since last interview'
   -1 = '-1 Inapplicable'
   -7 = '-7 DK'
   -8 = '-8 RF'
   -9 = '-9 Missing';
    VALUE DSHLPND
		0 = ' 0 Between 11 and 12 months since self care help ended'
		1 = '1 Month since self care help ended'
		2 = '2 Months since self care help ended'
		3 = '3 Months since self care help ended'
		4 = '4 Months since self care help ended'
		5 = '5 Months since self care help ended'
		6 = '6 Months since self care help ended'
		7 = '7 Months since self care help ended'
		8 = '8 Months since self care help ended'
		9 = '9 Months since self care help ended'
		10 = '10 Months since self care help ended'
		11 = '11 Months since self care help ended'
        -7 = '-7 No help last month and RF number of months since help ended'
        -8 = '-8 No help last month and DK number of months since help ended'
        -1 = '-1 Inapplicable'
		-2 = '-2 Not asked of continuing sample' 
        -9 = '-9 Missing'    ;

    VALUE DSHLPYRS
         0 = ' 0 None or less than 1 year of self care help'
        -7 = '-7 RF'
        -8 = '-8 DK'
        -1 = '-1 Inapplicable'
		-2 = '-2 Not asked of continuing sample' 
        -9 = '-9 Missing'    
	     997 = '997 since birth';
	VALUE SP5RH7W
        -7 = '-7 RF'
        -8 = '-8 DK'
        -1 = '-1 Inapplicable'
        -9 = '-9 Missing'      
		1 = "1 As an overnight patient in a hospital, nursing home, or rehab facility"
   		2 = "2 At an outpatient center, clinic, or doctors office or therapists office"
    	3 = "3 At home"
    	4 = "4 Somewhere else"  ;
	VALUE SP5LF5W
        -7 = '-7 RF'
        -8 = '-8 DK'
        -1 = '-1 Inapplicable'
        -9 = '-9 Missing'      
    	997 = "997 Number of hours vary each week"  ;

      VALUE  DMH_GRP
            1 = "1 Help started"
            2 = "2 Help ended"
            3 = "3 Help both interviews with gap"
            4 = "4 Help both interviews with no gap"
            5 = "5 Help between interviews only (month ended missing)"
            6 = "6 No help either interview or between"
           11 = "11 Help started (month started missing)"
           21 = "21 Help ended (month ended missing)"
           41 = "41 Help both interviews (DK whether gap)"
           61 = "61 No help either interview (DK whether help between)"
           -9 = "-9 Missing"
           -1 = "-1 Inapplicable"
		   -3 ="-3 Not asked of new sample"
         -999 = "-999 Not determined" ;

        VALUE  DMU_GRP
            1 = "1 Use started"
            2 = "2 Use ended"
            3 = "3 Use both interviews with gap"
            4 = "4 Use both interviews with no gap"
            5 = "5 Use between interviews only (month ended missing)"
            6 = "6 No use either interview or between"
           11 = "11 Use started (month started missing)"
           21 = "21 Use ended (month ended missing)"
           41 = "41 Use both interviews (DK whether gap)"
           61 = "61 No use either interview (DK whether use between)"
           -9 = "-9 Missing"
           -1 = "-1 Inapplicable"
		   -3 = "-3 Not asked of new sample"
         -999 = "-999 Not determined" ;

		VALUE  DMDS5FLG
            -1 = "-1 Inapplicable"
			-3 = "-3 Not asked of new sample"
             0 = "0 No current SP interview"
             1 = "1 No SP interview last round"
             2 = "2 Died and month death missing"
             3 = "3 Died <=1 month after last interview"
             4 = "4 Died 12-13 months after last interview"
             7 = "7 Skipped 1 or more help questions" ;
		VALUE  DS_GRP
            1 = "1 Help started"
            2 = "2 Help ended"
            3 = "3 Help both interviews with gap"
            4 = "4 Help both interviews with no gap"
            5 = "5 Help between interviews only"
            6 = "6 No help either interview or between"
           11 = "11 Help started (month started missing)"
           21 = "21 Help ended (month ended missing)"
           41 = "41 Help both interviews (DK whether gap)"
           61 = "61 No help either interview (DK whether help between)"
           -9 = "-9 Missing"
           -1 = "-1 Inapplicable"
		   -3 = "-3 Not asked of new sample"
         -999 = "-999 Not determined" ;
	  value groupmo 1 = "1 Started"
                	 2 = "2 Ended"
                     3 = "3 Both times with gap"
                     4 = "4 Both times no gap"
               		 5 = "5 Between only (end missing)"
                     6 = "6 Neither time AND not between"
                    11 = "11 Started (start missing)"
                    21 = "21 Ended (end missing)"
                    41 = "41 Both times (gap missing)"
                    61 = "61 Neither time (between missing)"
   			        -1= "-1 Inapplicable"
					-3="-3 Not asked of new sample"
   		          -7= "-7 RF"
   		          -8= "-8 DK"
   		          -9= "-9 Missing"
                  -999 = "-999 Not determined"
                   -99 = "-99 Partial" ;

		VALUE nw_mths  0 = "0 Less than 1 month"
             1 ="1 month"
             2 ="2 months"
             3 ="3 months"
             4 ="4 months"
             5 ="5 months"
             6 ="6 months"
             7 ="7 months"
             8 ="8 months"
             9 ="9 months"
             10= "10 months"
             11= "11 months"
             12= "12 months"
             13= "13 months"
             14= "14 months"
             15= "15 months"
             16= "16 months"
             17= "17 months"
             18= "18 months"
             19= "19 months"
             20= "20 months"
             90= "90 Last round disputed"
             999= "999 No months"
             -1= "-1 Inapplicable"
			 -3="-3 Not asked of new sample"
             -7= "-7 RF"
             -8= "-8 DK"
             -9= "-9 Missing"
             -10= "-10 Not ascertained"
             -12= "-12 Outside of range (greater than months between interviews)"
             -13= "-13 None"
             -999= "-999 Not determined"
             -99= "-99 Partial";
		 	VALUE chntinhh 
             1 ="1 Yes, not in household"
             -1= "-1 Inapplicable"
             -7= "-7 RF"
             -8= "-8 DK"
             -9= "-9 Missing";
		Value d4mssadd
			-1='-1 Inapplicable'
             0='0 no flags and added at undetermined section'
             1='1 no flags and added at CL section'
             2='2 no flags and added at DT section'
             3='3 no flags and added at EW section'
             4='4 no flags and added at HA section'
             5='5 no flags and added at HO section'
             6='6 no flags and added at MC section'
             7='7 no flags and added at MO section'
             8='8 no flags and added at PA section'
             9='9 no flags and added at PE section'
            10='10 no flags and added at SC section'
            11='11 no flags and added at SN section'
            12='12 no flags and added at CS section'
            13='13 no flags and added at HH section'
			14='14 no flags and added at IS section'
			15='15 no flags and added at HL section'
			16='16 no flags and added at SL section';
		VALUE HA5DWHL
			1 = "1 Meals on wheels last month"		
			-1 = "-1 Inapplicable";
		VALUE HA5DTKO
			1 = "1 Restaurant or take out last month"  
			-1 = "-1 Inapplicable";
		VALUE RE5BLDG				
             -7 = '-7 RF'
             -8 = '-8 DK'
             -1 = '-1 Inapplicable'
             -9 = '-9 Missing'
              1 = "1 Building has one floor"
              2 = "2 Building has multiple floors"   ;
run;
/* Section #2 - Input statement with variable name and location on the .txt file  
		Reminder - change [PATH] to reflect your file locations       */
Data SP_File;
INFILE  ".\formats\NHATS_Round_5_SP_File_V2.txt"

LRECL=5301 ;
INPUT @1 spid 8.
@9 r5dcontnew 2.
@11 r5dlmlint 2.
@13 r5dresid 2.
@15 r4dresid 2.
@17 r3dresid 2.
@19 r2dresid 2.
@21 r1dresid 2.
@23 r5dresidlml 2.
@25 r5breakoffst 8.
@33 r5breakoffqt $8.
@41 fl5newsample 2.
@43 is5resptype 2.
@45 is5reasnprx1 2.
@47 is5reasnprx2 2.
@49 is5reasnprx3 2.
@51 is5reasnprx4 2.
@53 is5reasnprx5 2.
@55 is5reasnprx6 2.
@57 is5reasnprx7 2.
@59 is5reasnprx9 2.
@61 is5tempres 2.
@63 r5dgender 2.
@65 r5d2intvrage 3.
@68 is5prxyrelat 2.
@70 is5prxygendr 2.
@72 is5famrrutin 2.
@74 is5proxlivsp 2.
@76 is5dproxyid $3.
@79 fl5spdied 2.
@81 re5spadrsnew 2.
@83 re5intplace 2.
@85 re5newstrct 2.
@87 re5newblgfl 2.
@89 re5mthmove 2.
@91 re5yearmove 4.
@95 re5placedec 2.
@97 re5alonedec 2.
@99 re5dresistrct 2.
@101 re5dbldg 2.
@103 re5dcensdiv 2.
@105 re5dresnew 2.
@107 fl5structure 2.
@109 fl5resnew 2.
@111 fl5facility 2.
@113 fl5hotype 2.
@115 fl5retirecom 2.
@117 pd5placedied 2.
@119 pd5homedied 2.
@121 pd5hospdied 2.
@123 pd5hospice1 2.
@125 pd5hospice2 2.
@127 pd5stayunit 2.
@129 pd5staydays 3.
@132 pd5staywks 2.
@134 pd5staymths 2.
@136 pd5stayyrs 2.
@138 pd5staymthpl 2.
@140 pd5placepre 2.
@142 pd5hospcelml 2.
@144 pd5alert 2.
@146 pd5outbed 2.
@148 r5d2deathage 3.
@151 fl5notalert 2.
@153 fl5notmobile 2.
@155 lm5pain 2.
@157 lm5painhlp 2.
@159 lm5painhlpam 2.
@161 lm5bre 2.
@163 lm5brehlp 2.
@165 lm5brehlpam 2.
@167 lm5sad 2.
@169 lm5sadhlp 2.
@171 lm5sadhlpam 2.
@173 lm5caredecis 2.
@175 lm5carenowan 2.
@177 lm5perscare 2.
@179 lm5respect 2.
@181 lm5informed 2.
@183 lm5doctor 2.
@185 lm5docclear 2.
@187 lm5relg 2.
@189 lm5relgamt 2.
@191 lm5ratecare 2.
@193 hc5health 2.
@195 hc5disescn1 2.
@197 hc5disescn2 2.
@199 hc5disescn3 2.
@201 hc5disescn4 2.
@203 hc5disescn5 2.
@205 hc5disescn6 2.
@207 hc5disescn7 2.
@209 hc5disescn8 2.
@211 hc5disescn9 2.
@213 hc5disescn10 2.
@215 hc5cancerty1 2.
@217 hc5dementage 3.
@220 hc5brokebon1 2.
@222 hc5brokebon2 2.
@224 hc5serdisill 2.
@226 hc5hosptstay 2.
@228 hc5hosovrnht 2.
@230 hc5kneesurg 2.
@232 hc5knesrgyr 2.
@234 hc5ageknesur 3.
@237 hc5hipsurg 2.
@239 hc5hipsrgyr 2.
@241 hc5agehipsur 3.
@244 hc5catarsurg 2.
@246 hc5catrsrgyr 2.
@248 hc5agecatsur 3.
@251 hc5bckspnsur 2.
@253 hc5backsrgyr 2.
@255 hc5agebcksrg 3.
@258 hc5heartsurg 2.
@260 hc5hartsrgyr 2.
@262 hc5agehrtsrg 3.
@265 hc5fllsinmth 2.
@267 hc5worryfall 2.
@269 hc5worrylimt 2.
@271 hc5faleninyr 2.
@273 hc5multifall 2.
@275 hc5depresan1 2.
@277 hc5depresan2 2.
@279 hc5depresan3 2.
@281 hc5depresan4 2.
@283 hc5aslep30mn 2.
@285 hc5trbfalbck 2.
@287 hc5sleepmed 2.
@289 ht5longlived 2.
@291 ht5mthslived 2.
@293 ht5yrslived 3.
@296 ht5longer5yr 2.
@298 ht5placedesc 2.
@300 ht5retiresen 2.
@302 ht5diffareun 2.
@304 ht5helpmedbd 2.
@306 ht5meals 2.
@308 ht5spacename 2.
@310 se5servcoff1 2.
@312 se5servcoff2 2.
@314 se5servcoff3 2.
@316 se5servcoff4 2.
@318 se5servcoff5 2.
@320 se5servcoff6 2.
@322 se5servcoff7 2.
@324 se5servcoff10 2.
@326 se5servcoff11 2.
@328 se5servcoff8 2.
@330 se5servcoff9 2.
@332 se5servcoff12 2.
@334 se5servcoff13 2.
@336 se5servused1 2.
@338 se5servused2 2.
@340 se5servused3 2.
@342 se5servused4 2.
@344 se5servused5 2.
@346 se5servused6 2.
@348 se5servused7 2.
@350 se5servused10 2.
@352 se5servused11 2.
@354 se5servused8 2.
@356 se5servused9 2.
@358 se5servused12 2.
@360 se5servused13 2.
@362 se5payservi1 2.
@364 se5payservi2 2.
@366 se5payservi3 2.
@368 se5payservi4 2.
@370 se5payservi5 2.
@372 se5payservi6 2.
@374 se5payservi7 2.
@376 se5payservi10 2.
@378 se5payservi11 2.
@380 se5payservi8 2.
@382 se5payservi9 2.
@384 se5payservi12 2.
@386 se5payservi13 2.
@388 hh5marchange 2.
@390 hh5martlstat 2.
@392 hh5yrendmarrnew 4.
@396 hh5yrendmarr 4.
@400 hh5yrsmarliv 2.
@402 hh5newspoprt 2.
@404 hh5spgender 2.
@406 hh5dspageall 2.
@408 hh5spouseduc 2.
@410 hh5spoupchlp 2.
@412 hh5livwthspo 2.
@414 hh5placekind 2.
@416 hh5othlvhere 2.
@418 hh5dmarstat 2.
@420 hh5dlvngarrg 2.
@422 hh5dhshldnum 2.
@424 hh5dhshldchd 2.
@426 hh5dspouseid $3.
@429 cs5sistrsnum 2.
@431 cs5brthrsnum 2.
@433 cs5dnumchild 2.
@435 cs5dnmstpchd 2.
@437 cs5dnumdaugh 2.
@439 cs5dnumson 2.
@441 sn5dnumsn 2.
@443 fl5noonetalk 2.
@445 ho5entrstair 2.
@447 ho5entrccomn 2.
@449 ho5entrnramp 2.
@451 ho5bldgamen1 2.
@453 ho5bldgamen2 2.
@455 ho5bldgamen3 2.
@457 ho5bldgamen4 2.
@459 ho5levelsflr 2.
@461 ho5homeamen1 2.
@463 ho5homeamen2 2.
@465 ho5homeamen3 2.
@467 ho5bathprivt 2.
@469 ho5bathamen1 2.
@471 ho5bathamen2 2.
@473 ho5bathamen3 2.
@475 ho5bathamen4 2.
@477 ho5bathamen5 2.
@479 ho5bathamen6 2.
@481 ho5bathamen7 2.
@483 ho5kitchnprv 2.
@485 ho5kitchncom 2.
@487 ho5microwave 2.
@489 ho5dbldg1 2.
@491 ho5dbldg2 2.
@493 ho5dbldg3 2.
@495 ho5dbldg4 2.
@497 ho5dbathprvt 2.
@499 ho5dkitchnpr 2.
@501 ho5dkitchnco 2.
@503 fl5bathgrbbr 2.
@505 fl5bathseat 2.
@507 fl5raisedtlt 2.
@509 fl5tltgrbbr 2.
@511 em5modhere1 2.
@513 em5addlstyr1 2.
@515 em5addlstyr2 2.
@517 em5addlstyr3 2.
@519 em5addlstyr4 2.
@521 em5addlstyr5 2.
@523 em5addlstyr6 2.
@525 em5addlstyr7 2.
@527 em5payyufam1 2.
@529 em5payyufam2 2.
@531 em5payyufam3 2.
@533 em5payyufam4 2.
@535 em5payyufam5 2.
@537 em5payyufam6 2.
@539 em5payyufam7 2.
@541 em5paydevce1 2.
@543 em5paydevce2 2.
@545 em5paydevce3 2.
@547 em5paydevce4 2.
@549 em5paydevce5 2.
@551 em5paydevce6 2.
@553 em5paydevce7 2.
@555 em5paydevce8 2.
@557 em5paydevce9 2.
@559 em5payaltgth 2.
@561 em5morls1000 2.
@563 em5morls100 2.
@565 cm5knowwell 2.
@567 cm5willnghlp 2.
@569 cm5peoptrstd 2.
@571 te5cellphone 2.
@573 te5othrphone 2.
@575 te5computer 2.
@577 te5compoth 2.
@579 te5tablet 2.
@581 te5emailtext 2.
@583 te5oftnemail 2.
@585 te5online 2.
@587 te5shoponli1 2.
@589 te5shoponli2 2.
@591 te5shoponli3 2.
@593 te5socialnet 2.
@595 te5intrntmd1 2.
@597 te5intrntmd2 2.
@599 te5intrntmd3 2.
@601 md5canewlker 2.
@603 md5cane 2.
@605 md5walker 2.
@607 md5wheelchar 2.
@609 md5whelcrspc 2.
@611 md5scooter 2.
@613 md5scterinsp 2.
@615 fl5cane 2.
@617 fl5walker 2.
@619 fl5wheelchr 2.
@621 fl5whlchrhom 2.
@623 fl5scooter 2.
@625 fl5scooterhm 2.
@627 ss5heringaid 2.
@629 ss5hearphone 2.
@631 ss5convwradi 2.
@633 ss5convquiet 2.
@635 ss5glasseswr 2.
@637 ss5seewellst 2.
@639 ss5seestvgls 2.
@641 ss5glasscls 2.
@643 ss5othvisaid 2.
@645 ss5glrednewp 2.
@647 ss5probchswl 2.
@649 ss5probspeak 2.
@651 ss5painbothr 2.
@653 ss5painlimts 2.
@655 ss5painmedof 2.
@657 ss5painwhe1 2.
@659 ss5painwhe2 2.
@661 ss5painwhe3 2.
@663 ss5painwhe4 2.
@665 ss5painwhe5 2.
@667 ss5painwhe6 2.
@669 ss5painwhe7 2.
@671 ss5painwhe8 2.
@673 ss5painwhe9 2.
@675 ss5painwhe10 2.
@677 ss5painwhe11 2.
@679 ss5painwhe12 2.
@681 ss5painwhe13 2.
@683 ss5probbreat 2.
@685 ss5prbbrlimt 2.
@687 ss5strnglmup 2.
@689 ss5uplimtact 2.
@691 ss5lwrbodstr 2.
@693 ss5lwrbodimp 2.
@695 ss5lowenergy 2.
@697 ss5loenlmtat 2.
@699 ss5prbbalcrd 2.
@701 ss5prbbalcnt 2.
@703 fl5deaf 2.
@705 fl5blind 2.
@707 pc5walk6blks 2.
@709 pc5walk3blks 2.
@711 pc5up20stair 2.
@713 pc5up10stair 2.
@715 pc5car20pnds 2.
@717 pc5car10pnds 2.
@719 pc5geonknees 2.
@721 pc5bendover 2.
@723 pc5hvobovrhd 2.
@725 pc5rechovrhd 2.
@727 pc5opnjarwhd 2.
@729 pc5grspsmobj 2.
@731 cp5memrygood 2.
@733 cp5knownspyr 2.
@735 cp5chgthink1 2.
@737 cp5chgthink2 2.
@739 cp5chgthink3 2.
@741 cp5chgthink4 2.
@743 cp5chgthink5 2.
@745 cp5chgthink6 2.
@747 cp5chgthink7 2.
@749 cp5chgthink8 2.
@751 cp5memcogpr1 2.
@753 cp5memcogpr2 2.
@755 cp5memcogpr3 2.
@757 cp5memcogpr4 2.
@759 cp5dad8dem 2.
@761 cg5speaktosp 2.
@763 cg5quesremem 2.
@765 cg5reascano1 2.
@767 cg5reascano2 2.
@769 cg5reascano3 2.
@771 cg5reascano4 2.
@773 cg5reascano5 2.
@775 cg5reascano6 2.
@777 cg5reascano7 2.
@779 cg5reascano8 2.
@781 cg5reascano9 2.
@783 cg5ratememry 2.
@785 cg5ofmemprob 2.
@787 cg5memcom1yr 2.
@789 cg5todaydat1 2.
@791 cg5todaydat2 2.
@793 cg5todaydat3 2.
@795 cg5todaydat5 2.
@797 cg5todaydat4 2.
@799 cg5todaydat6 2.
@801 cg5prewrdrcl 2.
@803 cg5dwrdlstnm 2.
@805 cg5wrdsrcal1 2.
@807 cg5wrdsrcal2 2.
@809 cg5wrdsrcal3 2.
@811 cg5wrdsrcal4 2.
@813 cg5wrdsrcal5 2.
@815 cg5wrdsrcal6 2.
@817 cg5wrdsrcal7 2.
@819 cg5wrdsrcal8 2.
@821 cg5wrdsrcal9 2.
@823 cg5wrdsrcal10 2.
@825 cg5dwrdimmrc 2.
@827 cg5dwrdinone 2.
@829 cg5dwrdirref 2.
@831 cg5wrdsntlst 2.
@833 cg5numnotlst 2.
@835 cg5probreca1 2.
@837 cg5probreca2 2.
@839 cg5probreca3 2.
@841 cg5probreca4 2.
@843 cg5probreca5 2.
@845 cg5dclkdraw 2.
@847 cg5dclkimgcl 2.
@849 cg5atdrwclck 2.
@851 cg5presidna1 2.
@853 cg5presidna2 2.
@855 cg5presidna3 2.
@857 cg5presidna4 2.
@859 cg5vpname1 2.
@861 cg5vpname2 2.
@863 cg5vpname3 2.
@865 cg5vpname4 2.
@867 cg5wrdsdcal1 2.
@869 cg5wrdsdcal2 2.
@871 cg5wrdsdcal3 2.
@873 cg5wrdsdcal4 2.
@875 cg5wrdsdcal5 2.
@877 cg5wrdsdcal6 2.
@879 cg5wrdsdcal7 2.
@881 cg5wrdsdcal8 2.
@883 cg5wrdsdcal9 2.
@885 cg5wrdsdca10 2.
@887 cg5dwrddlyrc 2.
@889 cg5dwrddnone 2.
@891 cg5dwrddrref 2.
@893 cg5wrdnotlst 2.
@895 cg5numwrdnot 2.
@897 cg5dwrd1rcl 2.
@899 cg5dwrd2rcl 2.
@901 cg5dwrd3rcl 2.
@903 cg5dwrd4rcl 2.
@905 cg5dwrd5rcl 2.
@907 cg5dwrd6rcl 2.
@909 cg5dwrd7rcl 2.
@911 cg5dwrd8rcl 2.
@913 cg5dwrd9rcl 2.
@915 cg5dwrd10rcl 2.
@917 cg5dwrd1dly 2.
@919 cg5dwrd2dly 2.
@921 cg5dwrd3dly 2.
@923 cg5dwrd4dly 2.
@925 cg5dwrd5dly 2.
@927 cg5dwrd6dly 2.
@929 cg5dwrd7dly 2.
@931 cg5dwrd8dly 2.
@933 cg5dwrd9dly 2.
@935 cg5dwrd10dly 2.
@937 mo5outoft 2.
@939 mo5outcane 2.
@941 mo5outwalkr 2.
@943 mo5outwlchr 2.
@945 mo5outsctr 2.
@947 mo5outhlp 2.
@949 mo5outslf 2.
@951 mo5outdif 2.
@953 mo5outyrgo 2.
@955 mo5outwout 2.
@957 mo5oftgoarea 2.
@959 mo5oflvslepr 2.
@961 mo5insdcane 2.
@963 mo5insdwalkr 2.
@965 mo5insdwlchr 2.
@967 mo5insdsctr 2.
@969 mo5oftholdwl 2.
@971 mo5insdhlp 2.
@973 mo5insdslf 2.
@975 mo5insddif 2.
@977 mo5insdyrgo 2.
@979 mo5insdwout 2.
@981 mo5beddev 2.
@983 mo5bedhlp 2.
@985 mo5bedslf 2.
@987 mo5beddif 2.
@989 mo5bedwout 2.
@991 mo5doutsfdf 2.
@993 mo5doutdevi 2.
@995 mo5douthelp 2.
@997 mo5dinsdsfdf 2.
@999 mo5dinsddevi 2.
@1001 mo5dinsdhelp 2.
@1003 mo5dbedsfdf 2.
@1005 mo5dbeddevi 2.
@1007 mo5dbedhelp 2.
@1009 fl5didntleav 2.
@1011 fl5ntlvrmslp 2.
@1013 dm5helpmobil 2.
@1015 dm5helpyrmor 2.
@1017 dm5yrsgethlp 3.
@1020 dm5mthgethlp 2.
@1022 dm5yrgethlp 4.
@1026 dm5helpstmo 2.
@1028 dm5helpstyr 4.
@1032 dm5helpendmo 2.
@1034 dm5helpendyr 4.
@1038 dm5nohelp 2.
@1040 dm5nohelpmos 2.
@1042 dm5lstyrcane 4.
@1046 dm5caneforyr 2.
@1048 dm5yrsuscane 3.
@1051 dm5mtfrtcane 2.
@1053 dm5yrfrtcane 4.
@1057 dm5devstmo 2.
@1059 dm5devstyr 4.
@1063 dm5devendmo 2.
@1065 dm5devendyr 4.
@1069 dm5nodev 2.
@1071 dm5nodevmos 2.
@1073 dm5mobhelp65 2.
@1075 dm5snc65mohl 2.
@1077 dm5at65uscan 2.
@1079 dm5snc65uscn 2.
@1081 dm5dhlpyr 2.
@1083 dm5dhlpst 2.
@1085 dm5dhlpend 2.
@1087 dm5dhlpyrs 3.
@1090 dm5ddeviyr 2.
@1092 dm5ddevist 2.
@1094 dm5ddeviend 2.
@1096 dm5ddeviyrs 3.
@1099 dm5dmohlp 4.
@1103 dm5dmodev 4.
@1107 dm5dmohlpgr 4.
@1111 dm5dmodevgr 4.
@1115 dmds5dintvl 4.
@1119 dm5flag 2.
@1121 dt5driveyr 2.
@1123 dt5oftedrive 2.
@1125 dt5lastdrove 2.
@1127 dt5mthltdrov 2.
@1129 dt5yrlstdrov 4.
@1133 dt5mthagodrv 2.
@1135 dt5yragoldrv 2.
@1137 dt5ageltdrov 3.
@1140 dt5avoidriv1 2.
@1142 dt5avoidriv2 2.
@1144 dt5avoidriv3 2.
@1146 dt5avoidriv4 2.
@1148 dt5getoplcs1 2.
@1150 dt5getoplcs2 2.
@1152 dt5getoplcs3 2.
@1154 dt5getoplcs4 2.
@1156 dt5getoplcs5 2.
@1158 dt5getoplcs6 2.
@1160 dt5getoplcs7 2.
@1162 dt5otfrfamtk 2.
@1164 fl5drives 2.
@1166 fl5drvlstyr 2.
@1168 fl5dneverdrv 2.
@1170 ha5laun 2.
@1172 ha5launslf 2.
@1174 ha5whrmachi1 2.
@1176 ha5whrmachi2 2.
@1178 ha5whrmachi3 2.
@1180 ha5whrmachi4 2.
@1182 ha5whrmachi5 2.
@1184 ha5whrmachi6 2.
@1186 ha5dlaunreas 2.
@1188 ha5laundif 2.
@1190 ha5launoft 2.
@1192 ha5launwout 2.
@1194 ha5shop 2.
@1196 ha5shopslf 2.
@1198 ha5howpaygr1 2.
@1200 ha5howpaygr2 2.
@1202 ha5howpaygr3 2.
@1204 ha5howpaygr4 2.
@1206 ha5howpaygr5 2.
@1208 ha5howpaygr6 2.
@1210 ha5howpaygr7 2.
@1212 ha5howgtstr1 2.
@1214 ha5howgtstr2 2.
@1216 ha5howgtstr3 2.
@1218 ha5howgtstr4 2.
@1220 ha5howgtstr5 2.
@1222 ha5howgtstr6 2.
@1224 ha5howgtstr7 2.
@1226 ha5howgtstr8 2.
@1228 ha5shopcart 2.
@1230 ha5shoplean 2.
@1232 ha5dshopreas 2.
@1234 ha5shopdif 2.
@1236 ha5shopoft 2.
@1238 ha5shopwout 2.
@1240 ha5meal 2.
@1242 ha5mealslf 2.
@1244 ha5restamels 2.
@1246 ha5mealwheel 2.
@1248 ha5oftmicrow 2.
@1250 ha5dmealreas 2.
@1252 ha5mealdif 2.
@1254 ha5mealoft 2.
@1256 ha5mealwout 2.
@1258 ha5bank 2.
@1260 ha5bankslf 2.
@1262 ha5dbankreas 2.
@1264 ha5bankdif 2.
@1266 ha5bankoft 2.
@1268 ha5bankwout 2.
@1270 ha5money 2.
@1272 ha5moneyhlp 2.
@1274 ha5dlaunsfdf 2.
@1276 ha5dshopsfdf 2.
@1278 ha5dmealsfdf 2.
@1280 ha5dbanksfdf 2.
@1282 ha5dmealwhl 2.
@1284 ha5dmealtkot 2.
@1286 sc5eatdev 2.
@1288 sc5eatdevoft 2.
@1290 sc5eathlp 2.
@1292 sc5eatslfoft 2.
@1294 sc5eatslfdif 2.
@1296 sc5eatwout 2.
@1298 sc5showrbat1 2.
@1300 sc5showrbat2 2.
@1302 sc5showrbat3 2.
@1304 sc5bdevdec 2.
@1306 sc5prfrshbth 2.
@1308 sc5scusgrbrs 2.
@1310 sc5shtubseat 2.
@1312 sc5bathhlp 2.
@1314 sc5bathoft 2.
@1316 sc5bathdif 2.
@1318 sc5bathyrgo 2.
@1320 sc5bathwout 2.
@1322 sc5usvartoi1 2.
@1324 sc5usvartoi2 2.
@1326 sc5usvartoi3 2.
@1328 sc5usvartoi4 2.
@1330 sc5toilhlp 2.
@1332 sc5toiloft 2.
@1334 sc5toildif 2.
@1336 sc5toilwout 2.
@1338 sc5dresoft 2.
@1340 sc5dresdev 2.
@1342 sc5dreshlp 2.
@1344 sc5dresslf 2.
@1346 sc5dresdif 2.
@1348 sc5dresyrgo 2.
@1350 sc5dreswout 2.
@1352 sc5deatdevi 2.
@1354 sc5deathelp 2.
@1356 sc5deatsfdf 2.
@1358 sc5dbathdevi 2.
@1360 sc5dbathhelp 2.
@1362 sc5dbathsfdf 2.
@1364 sc5dtoildevi 2.
@1366 sc5dtoilhelp 2.
@1368 sc5dtoilsfdf 2.
@1370 sc5ddresdevi 2.
@1372 sc5ddreshelp 2.
@1374 sc5ddressfdf 2.
@1376 fl5showering 2.
@1378 fl5takingbth 2.
@1380 fl5washingup 2.
@1382 ds5gethlpeat 2.
@1384 ds5hlpmrtnyr 2.
@1386 ds5yrsgethlp 3.
@1389 ds5mthgethlp 2.
@1391 ds5yrmthgethlp 4.
@1395 ds5helpstmo 2.
@1397 ds5helpstyr 4.
@1401 ds5helpendmo 2.
@1403 ds5helpendyr 4.
@1407 ds5nohelp 2.
@1409 ds5nohelpmos 2.
@1411 ds5gthptrn65 2.
@1413 ds5gthpsin65 2.
@1415 ds5dhlpyr 2.
@1417 ds5dhlpst 2.
@1419 ds5dhlpend 2.
@1421 ds5dhlpyrs 3.
@1424 ds5dschlp 4.
@1428 ds5dschlpgr 4.
@1432 ds5flag 2.
@1434 mc5meds 2.
@1436 mc5medstrk 2.
@1438 mc5medsslf 2.
@1440 mc5whrgtmed1 2.
@1442 mc5whrgtmed2 2.
@1444 mc5whrgtmed3 2.
@1446 mc5whrgtmed4 2.
@1448 mc5howpkupm1 2.
@1450 mc5howpkupm2 2.
@1452 mc5howpkupm3 2.
@1454 mc5medsrem 2.
@1456 mc5dmedsreas 2.
@1458 mc5medsdif 2.
@1460 mc5medsyrgo 2.
@1462 mc5medsmis 2.
@1464 mc5havregdoc 2.
@1466 mc5regdoclyr 2.
@1468 mc5hwgtregd1 2.
@1470 mc5hwgtregd2 2.
@1472 mc5hwgtregd3 2.
@1474 mc5hwgtregd4 2.
@1476 mc5hwgtregd5 2.
@1478 mc5hwgtregd6 2.
@1480 mc5hwgtregd7 2.
@1482 mc5hwgtregd8 2.
@1484 mc5hwgtregd9 2.
@1486 mc5ansitindr 2.
@1488 mc5tpersevr1 2.
@1490 mc5tpersevr2 2.
@1492 mc5tpersevr3 2.
@1494 mc5tpersevr4 2.
@1496 mc5chginspln 2.
@1498 mc5anhlpwdec 2.
@1500 mc5dmedssfdf 2.
@1502 pa5vistfrfam 2.
@1504 pa5hlkepfvst 2.
@1506 pa5trkpfrvis 2.
@1508 pa5impvstfam 2.
@1510 pa5attrelser 2.
@1512 pa5htkfrrlsr 2.
@1514 pa5trprrelsr 2.
@1516 pa5imprelser 2.
@1518 pa5clbmtgrac 2.
@1520 pa5hlkpfrclb 2.
@1522 pa5trprkpfgr 2.
@1524 pa5imparclub 2.
@1526 pa5outfrenjy 2.
@1528 pa5hlkpgoenj 2.
@1530 pa5trprgoout 2.
@1532 pa5impouteny 2.
@1534 pa5workfrpay 2.
@1536 pa5hlkpfrwrk 2.
@1538 pa5voltrwork 2.
@1540 pa5hlkpfrvol 2.
@1542 pa5prcranoth 2.
@1544 pa5evrgowalk 2.
@1546 pa5vigoractv 2.
@1548 pa5dofavact 2.
@1550 pa5helmfvact 2.
@1552 pa5fvactlimyr 2.
@1554 pa5fvactstill 3.
@1557 pa5actnwlim 2.
@1559 pa5actnwlimyr 2.
@1561 pa5dfavact 3.
@1564 pa1dv2favact 3.
@1567 rh5rehab 2.
@1569 rh5rehabmo 2.
@1571 rh5rehabweek 2.
@1573 rh5rehabsurg 2.
@1575 rh5surgcond 2.
@1577 rh5rehabcond 2.
@1579 rh5funcback 2.
@1581 rh5funchips 2.
@1583 rh5funcknees 2.
@1585 rh5funcfeet 2.
@1587 rh5funchands 2.
@1589 rh5funcwrist 2.
@1591 rh5funcshold 2.
@1593 rh5funchead 2.
@1595 rh5funcneck 2.
@1597 rh5funcarms 2.
@1599 rh5funclegs 2.
@1601 rh5funcstom 2.
@1603 rh5funcmouth 2.
@1605 rh5funcheart 2.
@1607 rh5funclung 2.
@1609 rh5funcos 2.
@1611 rh5funcnotsp 2.
@1613 rh5impchew 2.
@1615 rh5impspeak 2.
@1617 rh5impspain 2.
@1619 rh5impbreath 2.
@1621 rh5impweak 2.
@1623 rh5impmove 2.
@1625 rh5impenergy 2.
@1627 rh5impbal 2.
@1629 rh5impfall 2.
@1631 rh5impmemory 2.
@1633 rh5impnone 2.
@1635 rh5impbed 2.
@1637 rh5impwalk 2.
@1639 rh5impleave 2.
@1641 rh5impdistnc 2.
@1643 rh5impclimb 2.
@1645 rh5impdrive 2.
@1647 rh5imptransp 2.
@1649 rh5impnotths 2.
@1651 rh5impsc 2.
@1653 rh5imphh 2.
@1655 rh5impcomp 2.
@1657 rh5impwork 2.
@1659 rh5impcare 2.
@1661 rh5impactiv 2.
@1663 rh5impactnon 2.
@1665 rh5devcane 2.
@1667 rh5devwhlch 2.
@1669 rh5devramp 2.
@1671 rh5devstair 2.
@1673 rh5devtub 2.
@1675 rh5devtoil 2.
@1677 rh5deveat 2.
@1679 rh5devdres 2.
@1681 rh5devgrab 2.
@1683 rh5devcomp 2.
@1685 rh5devcar 2.
@1687 rh5devother 2.
@1689 rh5place1 2.
@1691 rh5place2 2.
@1693 rh5place3 2.
@1695 rh5place4 2.
@1697 rh5place5 2.
@1699 rh5placelast 2.
@1701 rh5ability 2.
@1703 rh5abilimp 2.
@1705 rh5abilworse 2.
@1707 rh5rehabnow 2.
@1709 rh5metgoals 2.
@1711 rh5metinsur 2.
@1713 rh5abilnow 2.
@1715 rh5nowimp 2.
@1717 rh5nowworse 2.
@1719 sd5smokedreg 2.
@1721 sd5smokesnow 2.
@1723 sd5numcigday 3.
@1726 sd5agesrtsmk 2.
@1728 sd5agelstsmk 3.
@1731 pe5whhndsign 2.
@1733 pe5surghdwrt 2.
@1735 pe5surgyside 2.
@1737 pe5flruppain 2.
@1739 pe5sideflrup 2.
@1741 pe5surgarmsh 2.
@1743 pe5sidsurgar 2.
@1745 pe5surgyhips 2.
@1747 pe5sidhipsrg 2.
@1749 pe5stndwhold 2.
@1751 pe5upchbyslf 2.
@1753 pe5wlkdsself 2.
@1755 fl5lefthand 2.
@1757 fl5righthand 2.
@1759 fl5eiherhand 2.
@1761 fl5lftgrptst 2.
@1763 fl5rhtgrptst 2.
@1765 fl5charstnds 2.
@1767 fl5balstands 2.
@1769 fl5wlkingrse 2.
@1771 ba5dblssadm 2.
@1773 ba5dblstadm 2.
@1775 ba5dblftadm 2.
@1777 ba5dblopadm 2.
@1779 ba5dblcladm 2.
@1781 wa5dwlkadm 2.
@1783 ch5dschradm 2.
@1785 ch5drchradm 2.
@1787 gr5dgripadm 2.
@1789 wc5dwaistadm 2.
@1791 pk5dpeakadm 2.
@1793 ab5datemonth 2.
@1795 ab5dateyear 4.
@1799 in5strtabhrs 4.
@1803 in5strtabmin 4.
@1807 in5strtmampm 2.
@1809 ba5sxsresult 2.
@1811 ba5blstdsecs 2.
@1813 ba5blstdhndr 2.
@1815 ba5rsn1ssstd 2.
@1817 ba5rsn2ssstd 2.
@1819 ba5rsn3ssstd 2.
@1821 ba5rsn4ssstd 2.
@1823 ba5rsn9ssstd 2.
@1825 ba5stdmreslt 2.
@1827 ba5stdmsecs 2.
@1829 ba5stdmhndr 2.
@1831 ba5rsn1ststd 2.
@1833 ba5rsn2ststd 2.
@1835 ba5rsn3ststd 2.
@1837 ba5rsn4ststd 2.
@1839 ba5rsn9ststd 2.
@1841 ba5ftdmreslt 2.
@1843 ba5ftdmsecs 2.
@1845 ba5ftdmhndr 2.
@1847 ba5rsn1ftstd 2.
@1849 ba5rsn2ftstd 2.
@1851 ba5rsn3ftstd 2.
@1853 ba5rsn4ftstd 2.
@1855 ba5rsn9ftstd 2.
@1857 ba51leoreslt 2.
@1859 ba51leosfsec 2.
@1861 ba51leohndr 2.
@1863 ba5rsn11leo 2.
@1865 ba5rsn21leo 2.
@1867 ba5rsn31leo 2.
@1869 ba5rsn41leo 2.
@1871 ba5rsn91leo 2.
@1873 ba51lecreslt 2.
@1875 ba51lecsfsec 2.
@1877 ba51lechndr 2.
@1879 ba5rsn11lec 2.
@1881 ba5rsn21lec 2.
@1883 ba5rsn31lec 2.
@1885 ba5rsn41lec 2.
@1887 ba5rsn91lec 2.
@1889 wa5wlkcorspc 2.
@1891 wa5wkaidused 2.
@1893 wa5wlkc1rslt 2.
@1895 wa5wlkc1secs 4.
@1899 wa5wlk1hndr 4.
@1903 wa5rsn11wkc 2.
@1905 wa5rsn21wkc 2.
@1907 wa5rsn31wkc 2.
@1909 wa5rsn41wkc 2.
@1911 wa5rsn51wkc 2.
@1913 wa5rsn91wkc 2.
@1915 wa5wkaidusc2 2.
@1917 wa5wlkc2rslt 2.
@1919 wa5wlkc2secs 4.
@1923 wa5wlk2hndr 4.
@1927 wa5rsn12wkc 2.
@1929 wa5rsn22wkc 2.
@1931 wa5rsn32wkc 2.
@1933 wa5rsn42wkc 2.
@1935 wa5rsn92wkc 2.
@1937 ch5chravail 2.
@1939 ch5chstcompl 2.
@1941 ch5chairheit 3.
@1944 ch5whlchrusd 2.
@1946 ch5sgchstres 2.
@1948 ch5armuse 2.
@1950 ch5rsn11chs 2.
@1952 ch5rsn21chs 2.
@1954 ch5rsn31chs 2.
@1956 ch5rsn41chs 2.
@1958 ch5rsn51chs 2.
@1960 ch5rsn91chs 2.
@1962 ch52chstrslt 2.
@1964 ch5chstndsec 2.
@1966 ch5chstdhndr 3.
@1969 ch5chstddone 2.
@1971 ch5chstntdn1 2.
@1973 ch5chstntdn2 2.
@1975 ch5chstntdn3 2.
@1977 ch5chstntdn4 2.
@1979 ch5chstntdn5 2.
@1981 ch5chstntdn9 2.
@1983 ch5chstntat1 2.
@1985 ch5chstntat2 2.
@1987 ch5chstntat3 2.
@1989 ch5chstntat4 2.
@1991 ch5chstntat9 2.
@1993 gr5handtstd1 2.
@1995 gr5adjgr1ps3 2.
@1997 gr5grp1reslt 2.
@1999 gr5grp1rdng 6.3
@2005 gr5grp1noat1 2.
@2007 gr5grp1noat2 2.
@2009 gr5grp1noat3 2.
@2011 gr5grp1noat4 2.
@2013 gr5grp1noat9 2.
@2015 gr5handtstd2 2.
@2017 gr5adjgr2ps3 2.
@2019 gr5grp2reslt 2.
@2021 gr5grp2rdng 6.3
@2027 gr5grp2noat1 2.
@2029 gr5grp2noat2 2.
@2031 gr5grp2noat3 2.
@2033 gr5grp2noat4 2.
@2035 gr5grp2noat9 2.
@2037 wc5measdiff1 2.
@2039 wc5measdiff2 2.
@2041 wc5measdiff3 2.
@2043 wc5measdiff4 2.
@2045 wc5measdiff5 2.
@2047 wc5measdiff6 2.
@2049 wc5measdiff9 2.
@2051 wc5waistrslt 4.
@2055 wc5wstmsrinc 4.
@2059 wc5wstmsrqrt 4.
@2063 wc5wstbulkcl 2.
@2065 wc5whomeasur 2.
@2067 wc5wstpostn 2.
@2069 wc5wstnotat1 2.
@2071 wc5wstnotat2 2.
@2073 wc5wstnotat3 2.
@2075 wc5wstnotat4 2.
@2077 wc5wstnotat5 2.
@2079 wc5wstnotat9 2.
@2081 pk5pkarf1pos 2.
@2083 pk5pkarfl1ef 2.
@2085 pk5pkarfl1rs 2.
@2087 pk5pkarfl1rd 3.
@2090 pk5pk1noatt1 2.
@2092 pk5pk1noatt2 2.
@2094 pk5pk1noatt3 2.
@2096 pk5pk1noatt4 2.
@2098 pk5pk1noatt9 2.
@2100 pk5paf2posit 2.
@2102 pk5pkarfl2ef 2.
@2104 pk5pkarfl2rs 2.
@2106 pk5pkarfl2rd 3.
@2109 pk5pk2noatt1 2.
@2111 pk5pk2noatt2 2.
@2113 pk5pk2noatt3 2.
@2115 pk5pk2noatt4 2.
@2117 pk5pk2noatt9 2.
@2119 cl5endtimhrs 2.
@2121 cl5endtimmin 4.
@2125 cl5endtmampm 2.
@2127 r5dnhatssppb 4.
@2131 r5dnhatsbasc 4.
@2135 r5dnhatswksc 4.
@2139 r5dnhatschsc 4.
@2143 r5dnhatsgrav 8.
@2151 r5dnhatsgrb 8.
@2159 r5dnhatspkav 8.
@2167 r5dnhatspkb 8.
@2175 r5dsppbmiss 2.
@2177 r5dorigsppb 2.
@2179 r5dorigbasc 2.
@2181 r5dorigwksc 2.
@2183 r5dorigchsc 2.
@2185 hw5currweigh 3.
@2188 hw5weighat50 3.
@2191 hw5lst10pnds 2.
@2193 hw5trytolose 2.
@2195 hw5howtallft 2.
@2197 hw5howtallin 3.
@2200 hw5tal50feet 2.
@2202 hw5tal50inch 3.
@2205 el5borninus 2.
@2207 el5hlthchild 2.
@2209 el5fingrowup 2.
@2211 el5lvbhpar15 2.
@2213 el5lvwmofaor 2.
@2215 el5higstschl 2.
@2217 el5mothalive 2.
@2219 el5fathalive 2.
@2221 el5dsameres 2.
@2223 el5dage2us 3.
@2226 rl5condspanh 2.
@2228 rl5spkothlan 2.
@2230 rl5unspokeng 2.
@2232 rl5spkengwel 2.
@2234 rl5dracehisp 2.
@2236 va5serarmfor 2.
@2238 va5memnatgrd 2.
@2240 va5disability 2.
@2242 wb5offelche1 2.
@2244 wb5offelche2 2.
@2246 wb5offelche3 2.
@2248 wb5offelche4 2.
@2250 wb5truestme1 2.
@2252 wb5truestme2 2.
@2254 wb5truestme3 2.
@2256 wb5truestme4 2.
@2258 wb5ageyofeel 3.
@2261 wb5agrwstmt1 2.
@2263 wb5agrwstmt2 2.
@2265 wb5agrwstmt3 2.
@2267 ip5covmedcad 2.
@2269 ip5otdrugcov 2.
@2271 ip5mgapmedsp 2.
@2273 ip5cmedicaid 2.
@2275 ip5covtricar 2.
@2277 ip5nginslast 2.
@2279 ip5nginsnurs 2.
@2281 ip5typcarco1 2.
@2283 ip5typcarco2 2.
@2285 ip5typcarco3 2.
@2287 ip5paypremms 8.
@2295 ip5longhadpl 2.
@2297 ip5numyears 2.
@2299 ip5agepurpol 3.
@2302 lf5workfpay 2.
@2304 lf5abstlstwk 2.
@2306 lf5wrkplstmn 2.
@2308 lf5mrthnonjb 2.
@2310 lf5hrswkwork 4.
@2314 lf5hrwrkltwk 4.
@2318 lf5hrwrklstw 4.
@2322 lf5oftpaid 2.
@2324 lf5lstpaychk 2.
@2326 lf5pychkamnt 6.
@2332 lf5perhrpay 6.2  
@2338 lf5perdaypay 6.2
@2344 lf5ernfrmwrk 6. 
@2350 lf5occupaton 4.
@2354 lf5doccpctgy 4.
@2358 lf5diffwrknw 4. 
@2362 lf5doccup 4.
@2366 lf5huswifwrk 8.
@2374 lf5huwpaearn 8.
@2382 hp5ownrentot 2.
@2384 hp5mrtpadoff 2.
@2386 hp5mthlymort 8.
@2394 hp5mortpaymt 8.
@2402 hp5whnpayoff 4.
@2406 hp5amtstlowe 8.
@2414 hp5amoutowed 8.
@2422 hp5homevalue 8.
@2430 hp5homvalamt 8.
@2438 hp5payrent 2. 
@2440 hp5rentamt 8.
@2448 hp5rentamout 8. 
@2456 hp5sec8pubsn 8. 
@2464 ia5recsspa1 2.
@2466 ia5recsspa2 2.
@2468 ia5recsspa3 2.
@2470 ia5howrecssp 2.
@2472 ia5recssils1 2.
@2474 ia5recssils2 2.
@2476 ia5recssils3 2.
@2478 ia5rvapayls1 2.
@2480 ia5rvapayls2 2.
@2482 ia5rvapayls3 2.
@2484 ia5penjobou1 2.
@2486 ia5penjobou2 2.
@2488 ia5penjobou3 2. 
@2490 ia5iraothac1 2.
@2492 ia5iraothac2 2.
@2494 ia5iraothac3 2.
@2496 ia5mutfdstk1 2.
@2498 ia5mutfdstk2 2.
@2500 ia5mutfdstk3 2.
@2502 ia5mutfdstk4 2.
@2504 ia5ownbond1 2.
@2506 ia5ownbond2 2.
@2508 ia5ownbond3 2.
@2510 ia5ownbond4 2.
@2512 ia5bnkacccd1 2.
@2514 ia5bnkacccd2 2.
@2516 ia5bnkacccd3 2.
@2518 ia5bnkacccd4 2.
@2520 ia5bnkacccd5 2.
@2522 ia5bnkacccd6 2.
@2524 ia5bnkacccd7 2.
@2526 ia5bnkacccd8 2.
@2528 ia5bnkacccd9 2.
@2530 ia5bnkaccc10 2.
@2532 ia5bnkaccc11 2.
@2534 ia5bnkaccc12 2.
@2536 ia5realestt1 2.
@2538 ia5realestt2 2.
@2540 ia5realestt3 2.
@2542 ia5realestt4 2.
@2544 ia5ssrrpymnt 2.
@2546 ia5ssrrjtamt 4.
@2550 ia5ssrrjtest 2.
@2552 ia5ssrrspamt 4.
@2556 ia5ssrrspest 2.
@2558 ia5ssrrptamt 4.
@2562 ia5ssrrptest 2.
@2564 ia5ssipymnt 2.
@2566 ia5ssijtamt 4.
@2570 ia5ssijtest 2.
@2572 ia5ssispamt 4.
@2576 ia5ssispest 2.
@2578 ia5ssiptamt 4.
@2582 ia5ssiptest 2. 
@2584 ia5vapymnt 2.
@2586 ia5vajtamt 4.
@2590 ia5vajtest 2.
@2592 ia5vaspamt 4.
@2596 ia5vaspest 2.
@2598 ia5vaptamt 4.
@2602 ia5vaptest 2.
@2604 ia5penpymt 2.
@2606 ia5penjtamt 4.
@2610 ia5penjtest 2.
@2612 ia5penspamt 4.
@2616 ia5penspest 2.
@2618 ia5penptamt 4.
@2622 ia5penptest 2.
@2624 ia5retworth 2.
@2626 ia5retjtwrt 8.
@2634 ia5retjtest 2.
@2636 ia5retspwrt 8.
@2644 ia5retspest 2.
@2646 ia5retptwrt 8.
@2654 ia5retptest 2.
@2656 ia5rtlmwdrw 2.
@2658 ia5rtlmjtwdr 6.
@2664 ia5rtlmjtest 2.
@2666 ia5rtlmspwdr 6.
@2672 ia5rtlmspest 2.
@2674 ia5rtlmptwdr 6.
@2680 ia5rtlmptest 2.
@2682 ia5rtyrwdrw 2.
@2684 ia5rtyrjtamt 8.
@2692 ia5rtyrjtest 2.
@2694 ia5rtyrspamt 8.
@2702 ia5rtyrspest 2.
@2704 ia5rtyrptamt 8.
@2712 ia5rtyrptest 2.
@2714 ia5skbdwrth 2.
@2716 ia5skbdjtwrt 8.
@2724 ia5skbdjtest 2.
@2726 ia5bndjtest 2.
@2728 ia5skbdspwrt 8.
@2736 ia5skbdspest 2.
@2738 ia5bndspest 2.
@2740 ia5skbdptwrt 8.
@2748 ia5skbdptest 2.
@2750 ia5bndptest 2.
@2752 ia5bkcdwrth 2. 
@2754 ia5bkcdjtwrt 8.
@2762 ia5bkcdjtest 2.
@2764 ia5bnkjtest 2.
@2766 ia5bkcdspwrt 8.
@2774 ia5bkcdspest 2.
@2776 ia5bnkspest 2.
@2778 ia5bkcdptwrt 8.
@2786 ia5bkcdptest 2.
@2788 ia5bnkptest 2.
@2790 ia5itdvinc 2.
@2792 ia5itdvjtamt 6.
@2798 ia5itdvjtest 2.
@2800 ia5itdvspamt 4.
@2804 ia5itdvspest 2.
@2806 ia5itdvptamt 4.
@2810 ia5itdvptest 2.
@2812 ia5brewrt 2.   
@2814 ia5brejtwrt 8.
@2822 ia5brejtest 2.
@2824 ia5brespwrt 8.
@2832 ia5brespest 2.
@2834 ia5breptwrt 8.
@2842 ia5breptest 2.
@2844 ia5breiinc 2.
@2846 ia5breijtamt 8.
@2854 ia5breijtest 2.
@2856 ia5breispamt 8.
@2864 ia5breispest 2.
@2866 ia5breiptamt 8.
@2874 ia5breiptest 2.
@2876 ia5totinc 8.   
@2884 ia5toincimf 2.
@2886 ia5toincim1 8.
@2894 ia5toincim2 8.
@2902 ia5toincim3 8.
@2910 ia5toincim4 8.
@2918 ia5toincim5 8.
@2926 ia5toincesjt 2.
@2928 ia5eincimjf 2.
@2930 ia5eincimj1 2.
@2932 ia5eincimj2 2.
@2934 ia5eincimj3 2.
@2936 ia5eincimj4 2.
@2938 ia5eincimj5 2.
@2940 ia5toincessg 2.
@2942 ia5eincimsf 2.
@2944 ia5eincims1 2.
@2946 ia5eincims2 2.
@2948 ia5eincims3 2.
@2950 ia5eincims4 2.
@2952 ia5eincims5 2.
@2954 co5owncartrv 2.
@2956 co5manyvhcls 2.
@2958 co5valuevehi 7. 
@2965 co5vehivalue 2.
@2967 ew5pycredbal 2.
@2969 ew5crecardeb 2.
@2971 ew5credcdmed 2.
@2973 ew5amtcrdmed 2.
@2975 ew5medpaovtm 2.
@2977 ew5ampadovrt 2.
@2979 ew5finhlpfam 2.
@2981 ew5whohelfi1 2.
@2983 ew5whohelfi2 2.
@2985 ew5atchhelyr 2.
@2987 ew5fingftfam 2.
@2989 ew5whregoth1 2.
@2991 ew5whregoth2 2.
@2993 ew5whregoth3 2.
@2995 ew5amthlpgiv 2.
@2997 ew5progneed1 2.
@2999 ew5progneed2 2.
@3001 ew5progneed3 2.
@3003 ew5mealskip1 2.
@3005 ew5mealskip2 2.
@3007 ew5nopayhous 2.
@3009 ew5nopayutil 2.
@3011 ew5nopaymed 2.
@3013 ls5evdayact1 2.
@3015 ls5evdayact2 2.
@3017 ls5evdayact3 2.
@3019 ls5evdayact4 2.
@3021 ls5evdayact5 2.
@3023 ls5evdayact6 2.
@3025 ls5evdayact7 2.
@3027 ls5evdayact8 2.
@3029 ls5ableto1 2.
@3031 ls5ableto2 2.
@3033 ls5ableto3 2.
@3035 ls5ableto4 2.
@3037 ls5ableto5 2.
@3039 ls5ableto6 2.
@3041 ls5ableto7 2.
@3043 ls5diskefrm1 2.
@3045 ls5diskefrm2 2.
@3047 ls5diskefrm3 2.
@3049 ls5diskefrm4 2.
@3051 ls5diskefrm5 2.
@3053 ls5diskefrm6 2.
@3055 ls5diskefrm7 2.
@3057 ir5intlang 2.
@3059 ir5spattitud 2.
@3061 ir5undrstand 2.
@3063 ir5sppresent 2.
@3065 ir5spnotprs1 2.
@3067 ir5spnotprs2 2.
@3069 ir5spnotprs3 2.
@3071 ir5spnotprs4 2.
@3073 ir5spnotprs5 2.
@3075 ir5spnotprs6 2.
@3077 ir5intvwhlp 2.
@3079 ir5prsnhlp1 2.
@3081 ir5prsnhlp2 2.
@3083 ir5prsnhlp3 2.
@3085 ir5prsnhlp4 2.
@3087 ir5prsnhlp5 2.
@3089 ir5prsnhlp6 2.
@3091 ir5prsnhlp91 2.
@3093 ir5demolang1 2.
@3095 ir5sessions 2.
@3097 ir5sessrsn1 2.
@3099 ir5sessrsn2 2.
@3101 ir5sessrsn3 2.
@3103 ir5sessrsn91 2.
@3105 ir5conhomapt 2.
@3107 ir5insidhome 2.
@3109 ir5condihom1 2.
@3111 ir5condihom2 2.
@3113 ir5condihom3 2.
@3115 ir5condihom4 2.
@3117 ir5condihom5 2.
@3119 ir5clutterr1 2.
@3121 ir5clutterr2 2.
@3123 ir5areacond1 2.
@3125 ir5areacond2 2.
@3127 ir5areacond3 2.
@3129 ir5condhome1 2.
@3131 ir5condhome2 2.
@3133 ir5condhome3 2.
@3135 ir5condhome4 2.
@3137 ir5condhome5 2.
@3139 ir5condhome6 2. 
@3141 fq5dfacdescr 2.
@3143 fq5dosfacd 2.
@3145 fq5prtlivnam 2.
@3147 fq5dfacarea 2.
@3149 fq5dosfaca 2.
@3151 fq5assdnrsng 2.
@3153 fq5othrlevls 2.
@3155 fq5whotlevl1 2.
@3157 fq5whotlevl2 2.
@3159 fq5whotlevl3 2.
@3161 fq5whotlevl4 2.
@3163 fq5whotlevl5 2.
@3165 fq5servaval1 2.
@3167 fq5servaval2 2.
@3169 fq5servaval3 2.
@3171 fq5servaval4 2.
@3173 fq5servaval5 2.
@3175 fq5servaval6 2.
@3177 fq5servaval7 2.
@3179 fq5servaval10 2.
@3181 fq5servaval11 2.
@3183 fq5servaval8 2.
@3185 fq5servaval9 2.
@3187 fq5servaval12 2.
@3189 fq5servaval13 2.
@3191 fq5paysourc1 6.
@3197 fq5paysourc2 6.
@3203 fq5paysourc3 6.
@3209 fq5paysourc4 6.
@3215 fq5paysourc5 6.
@3221 fq5paysourc6 6.
@3227 fq5totalpaym 8.
@3235 fq5mnthlyamt 5.
@3240 fq5primpayer 2.
@3242 fq5govsource 2.
@3244 fq5dlocsp 2.
@3246 w5anfinwgt0 18.11
@3264 w5anfinwgt1 18.11   
@3282 w5anfinwgt2 18.11 
@3300 w5anfinwgt3 18.11 
@3318 w5anfinwgt4 18.11 
@3336 w5anfinwgt5 18.11
@3354 w5anfinwgt6 18.11
@3372 w5anfinwgt7 18.11
@3390 w5anfinwgt8 18.11
@3408 w5anfinwgt9 18.11 
@3426 w5anfinwgt10 18.11
@3444 w5anfinwgt11 18.11
@3462 w5anfinwgt12 18.11
@3480 w5anfinwgt13 18.11
@3498 w5anfinwgt14 18.11
@3516 w5anfinwgt15 18.11
@3534 w5anfinwgt16 18.11
@3552 w5anfinwgt17 18.11
@3570 w5anfinwgt18 18.11
@3588 w5anfinwgt19 18.11
@3606 w5anfinwgt20 18.11
@3624 w5anfinwgt21 18.11
@3642 w5anfinwgt22 18.11
@3660 w5anfinwgt23 18.11
@3678 w5anfinwgt24 18.11
@3696 w5anfinwgt25 18.11
@3714 w5anfinwgt26 18.11
@3732 w5anfinwgt27 18.11
@3750 w5anfinwgt28 18.11
@3768 w5anfinwgt29 18.11
@3786 w5anfinwgt30 18.11
@3804 w5anfinwgt31 18.11
@3822 w5anfinwgt32 18.11
@3840 w5anfinwgt33 18.11
@3858 w5anfinwgt34 18.11
@3876 w5anfinwgt35 18.11
@3894 w5anfinwgt36 18.11
@3912 w5anfinwgt37 18.11
@3930 w5anfinwgt38 18.11
@3948 w5anfinwgt39 18.11
@3966 w5anfinwgt40 18.11
@3984 w5anfinwgt41 18.11
@4002 w5anfinwgt42 18.11
@4020 w5anfinwgt43 18.11
@4038 w5anfinwgt44 18.11
@4056 w5anfinwgt45 18.11
@4074 w5anfinwgt46 18.11
@4092 w5anfinwgt47 18.11
@4110 w5anfinwgt48 18.11
@4128 w5anfinwgt49 18.11
@4146 w5anfinwgt50 18.11
@4164 w5anfinwgt51 18.11
@4182 w5anfinwgt52 18.11
@4200 w5anfinwgt53 18.11
@4218 w5anfinwgt54 18.11
@4236 w5anfinwgt55 18.11
@4254 w5anfinwgt56 18.11 						
@4272 w5an2011wgt0 18.11
@4290 w5an2011wgt1 18.11
@4308 w5an2011wgt2 18.11
@4326 w5an2011wgt3 18.11
@4344 w5an2011wgt4 18.11
@4362 w5an2011wgt5 18.11
@4380 w5an2011wgt6 18.11
@4398 w5an2011wgt7 18.11
@4416 w5an2011wgt8 18.11
@4434 w5an2011wgt9 18.11
@4452 w5an2011wgt10 18.11
@4470 w5an2011wgt11 18.11
@4488 w5an2011wgt12 18.11
@4506 w5an2011wgt13 18.11
@4524 w5an2011wgt14 18.11
@4542 w5an2011wgt15 18.11
@4560 w5an2011wgt16 18.11
@4578 w5an2011wgt17 18.11
@4596 w5an2011wgt18 18.11
@4614 w5an2011wgt19 18.11
@4632 w5an2011wgt20 18.11
@4650 w5an2011wgt21 18.11
@4668 w5an2011wgt22 18.11
@4686 w5an2011wgt23 18.11
@4704 w5an2011wgt24 18.11
@4722 w5an2011wgt25 18.11
@4740 w5an2011wgt26 18.11
@4758 w5an2011wgt27 18.11
@4776 w5an2011wgt28 18.11
@4794 w5an2011wgt29 18.11
@4812 w5an2011wgt30 18.11
@4830 w5an2011wgt31 18.11
@4848 w5an2011wgt32 18.11
@4866 w5an2011wgt33 18.11
@4884 w5an2011wgt34 18.11
@4902 w5an2011wgt35 18.11
@4920 w5an2011wgt36 18.11
@4938 w5an2011wgt37 18.11
@4956 w5an2011wgt38 18.11
@4974 w5an2011wgt39 18.11
@4992 w5an2011wgt40 18.11
@5010 w5an2011wgt41 18.11
@5028 w5an2011wgt42 18.11
@5046 w5an2011wgt43 18.11
@5064 w5an2011wgt44 18.11
@5082 w5an2011wgt45 18.11
@5100 w5an2011wgt46 18.11
@5118 w5an2011wgt47 18.11
@5136 w5an2011wgt48 18.11
@5154 w5an2011wgt49 18.11
@5172 w5an2011wgt50 18.11
@5190 w5an2011wgt51 18.11
@5208 w5an2011wgt52 18.11
@5226 w5an2011wgt53 18.11
@5244 w5an2011wgt54 18.11
@5262 w5an2011wgt55 18.11
@5280 w5an2011wgt56 18.11
@5298 w5varstrat 2.
@5300 w5varunit 2.;

/* Section #3 - format assignment statement   */
	format 
r5dcontnew dcontnew.
r5dlmlint DLMLINT.
r5dresid f_dresid.
r4dresid f4dresid.
r3dresid f3dresid.
r2dresid f2dresid.
r1dresid R1DRESID.
r5dresidlml D_LMLLOC.
r5breakoffst RFDK_B.
r5breakoffqt $RFDK_C.
fl5newsample RFDK_YN.
is5resptype W200030W.
is5reasnprx1 RFDK_YN.
is5reasnprx2 RFDK_YN.
is5reasnprx3 RFDK_YN.
is5reasnprx4 RFDK_YN.
is5reasnprx5 RFDK_YN.
is5reasnprx6 RFDK_YN.
is5reasnprx7 RFDK_YN.
is5reasnprx9 RFDK_YN.
is5tempres W200032W.
r5dgender w200002w.
r5d2intvrage D2INTVRA.
is5prxyrelat W200035W.
is5prxygendr W200002W.
is5famrrutin W200036W.
is5proxlivsp W200011W.
is5dproxyid $RFDK_C.
fl5spdied W200011W.
re5spadrsnew W200037W.
re5intplace W200011W.
re5newstrct W200018W.
re5newblgfl W200021W.
re5mthmove W200038W.
re5yearmove W200039W.
re5placedec W200011W.
re5alonedec W200011W.
re5dresistrct W200018W.
re5dbldg RE5BLDG.  
re5dcensdiv CENDIV.
re5dresnew dresnew.
fl5structure W200020W.
fl5resnew W200011W.
fl5facility W200011W.
fl5hotype W200022W.
fl5retirecom W200011W.
pd5placedied W200041W.
pd5homedied W200042W.
pd5hospdied W200043W.
pd5hospice1 W200011W.
pd5hospice2 W200044W.
pd5stayunit W200045W.
pd5staydays RFDK_F.
pd5staywks RFDK_F.
pd5staymths RFDK_F.
pd5stayyrs RFDK_F.
pd5staymthpl W200011W.
pd5placepre SP30046W.
pd5hospcelml W200011W.
pd5alert W200047W.
pd5outbed W200047W.
r5d2deathage D2INTVRA.
fl5notalert W200011W.
fl5notmobile W200011W.
lm5pain W200011W.
lm5painhlp W200011W.
lm5painhlpam W200048W.
lm5bre W200011W.
lm5brehlp W200011W.
lm5brehlpam W200048W.
lm5sad W200011W.
lm5sadhlp W200011W.
lm5sadhlpam W200048W.
lm5caredecis W200049W.
lm5carenowan W200049W.
lm5perscare W200050W.
lm5respect W200050W.
lm5informed W200050W.
lm5doctor W200049W.
lm5docclear W200011W.
lm5relg W200049W.
lm5relgamt W200011W.
lm5ratecare SP30051W.
hc5health W200051W.
hc5disescn1 W200011W.
hc5disescn2 W200011W.
hc5disescn3 W200011W.
hc5disescn4 W200011W.
hc5disescn5 W200011W.
hc5disescn6 W200011W.
hc5disescn7 W200011W.
hc5disescn8 W200011W.
hc5disescn9 W200011W.
hc5disescn10 W200011W.
hc5cancerty1 RFDK_YN.
hc5dementage RFDK_F.
hc5brokebon1 W200011W.
hc5brokebon2 W200011W.
hc5serdisill RFDK_YN.
hc5hosptstay W200011W.
hc5hosovrnht RFDK_F.
hc5kneesurg RFDK_YN.
hc5knesrgyr W200011W.
hc5ageknesur RFDK_YN.
hc5hipsurg RFDK_YN.
hc5hipsrgyr W200011W.
hc5agehipsur RFDK_YN.
hc5catarsurg RFDK_YN.
hc5catrsrgyr W200011W.
hc5agecatsur RFDK_YN.
hc5bckspnsur RFDK_YN.
hc5backsrgyr W200011W.
hc5agebcksrg RFDK_YN.
hc5heartsurg RFDK_YN.
hc5hartsrgyr W200011W.
hc5agehrtsrg RFDK_YN.
hc5fllsinmth W200011W.
hc5worryfall W200011W.
hc5worrylimt W200011W.
hc5faleninyr W200011W.
hc5multifall W200011W.
hc5depresan1 W200052W.
hc5depresan2 W200052W.
hc5depresan3 W200052W.
hc5depresan4 W200052W.
hc5aslep30mn W200053W.
hc5trbfalbck W200054W.
hc5sleepmed W200053W.
ht5longlived W500058W.
ht5mthslived RFDK_F.
ht5yrslived RFDK_F.
ht5longer5yr RFDK_YN.
ht5placedesc W200055W.
ht5retiresen W200011W.
ht5diffareun W200011W.
ht5helpmedbd W200011W.
ht5meals W200011W.
ht5spacename W200057W.
se5servcoff1 W200011W.
se5servcoff2 W200011W.
se5servcoff3 W200011W.
se5servcoff4 W200011W.
se5servcoff5 W200011W.
se5servcoff6 W200011W.
se5servcoff7 W200011W.
se5servcoff10 RFDK_YN.
se5servcoff11 RFDK_YN.
se5servcoff8 W200011W.
se5servcoff9 W200011W.
se5servcoff12 RFDK_YN.
se5servcoff13 RFDK_YN.
se5servused1 W200011W.
se5servused2 W200011W.
se5servused3 W200011W.
se5servused4 W200011W.
se5servused5 W200011W.
se5servused6 W200011W.
se5servused7 W200011W.
se5servused10 RFDK_YN.
se5servused11 RFDK_YN.
se5servused8 W200011W.
se5servused9 W200011W.
se5servused12 RFDK_YN.
se5servused13 RFDK_YN.
se5payservi1 W200147W.
se5payservi2 W200147W.
se5payservi3 W200147W.
se5payservi4 W200147W.
se5payservi5 W200147W.
se5payservi6 W200147W.
se5payservi7 W200147W.
se5payservi10 W200147W.
se5payservi11 W200147W.
se5payservi8 W200147W.
se5payservi9 W200147W.
se5payservi12 W200147W.
se5payservi13 W200147W.
hh5marchange W200011W.
hh5martlstat W200010W.
hh5yrendmarrnew RFDK_F.
hh5yrendmarr RFDK_F.
hh5yrsmarliv RFDK_F.
hh5newspoprt W200058W.
hh5spgender W200002W.
hh5dspageall DSPSAGEC.
hh5spouseduc W200005W.
hh5spoupchlp W200011W.
hh5livwthspo W200011W.
hh5placekind W200060W.
hh5othlvhere RFDK_YN.
hh5dmarstat DMARSTAT.
hh5dlvngarrg LVGARRG.
hh5dhshldnum RFDK_F.
hh5dhshldchd RFDK_F.
hh5dspouseid $RFDK_C.
cs5sistrsnum RFDK_F.
cs5brthrsnum RFDK_F.
cs5dnumchild RFDK_F.
cs5dnmstpchd RFDK_F.
cs5dnumdaugh RFDK_F.
cs5dnumson RFDK_F.
sn5dnumsn RFDK_F.
fl5noonetalk W200011W.
ho5entrstair W200011W.
ho5entrccomn W200067W.
ho5entrnramp W200011W.
ho5bldgamen1 W200011W.
ho5bldgamen2 W200011W.
ho5bldgamen3 W200011W.
ho5bldgamen4 W200011W.
ho5levelsflr W200068W.
ho5homeamen1 W200011W.
ho5homeamen2 W200011W.
ho5homeamen3 W200011W.
ho5bathprivt W200011W.
ho5bathamen1 W200011W.
ho5bathamen2 W200011W.
ho5bathamen3 W200011W.
ho5bathamen4 W200011W.
ho5bathamen5 W200011W.
ho5bathamen6 W200011W.
ho5bathamen7 W200011W.
ho5kitchnprv W200011W.
ho5kitchncom W200011W.
ho5microwave W200011W.
ho5dbldg1 RFDK_YN.
ho5dbldg2 RFDK_YN.
ho5dbldg3 RFDK_YN.
ho5dbldg4 RFDK_YN.
ho5dbathprvt RFDK_YN.
ho5dkitchnpr RFDK_YN.
ho5dkitchnco RFDK_YN.
fl5bathgrbbr W200011W.
fl5bathseat W200011W.
fl5raisedtlt W200011W.
fl5tltgrbbr W200011W.
em5modhere1 W200069W.
em5addlstyr1 W200011W.
em5addlstyr2 W200011W.
em5addlstyr3 W200011W.
em5addlstyr4 W200011W.
em5addlstyr5 W200011W.
em5addlstyr6 W200011W.
em5addlstyr7 W200011W.
em5payyufam1 W200011W.
em5payyufam2 W200011W.
em5payyufam3 W200011W.
em5payyufam4 W200011W.
em5payyufam5 W200011W.
em5payyufam6 W200011W.
em5payyufam7 W200011W.
em5paydevce1 W200011W.
em5paydevce2 W200011W.
em5paydevce3 W200011W.
em5paydevce4 W200011W.
em5paydevce5 W200011W.
em5paydevce6 W200011W.
em5paydevce7 W200011W.
em5paydevce8 W200011W.
em5paydevce9 W200011W.
em5payaltgth W200070W.
em5morls1000 W200071W.
em5morls100 W200072W.
cm5knowwell W200126W.
cm5willnghlp W200126W.
cm5peoptrstd W200126W.
te5cellphone W200011W.
te5othrphone W200011W.
te5computer W200073W.
te5compoth W200011W.
te5tablet SP30076W.
te5emailtext W200011W.
te5oftnemail W200074W.
te5online W200011W.
te5shoponli1 W200011W.
te5shoponli2 W200011W.
te5shoponli3 W200011W.
te5socialnet W200011W.
te5intrntmd1 W200011W.
te5intrntmd2 W200011W.
te5intrntmd3 W200011W.
md5canewlker W200011W.
md5cane W200011W.
md5walker W200011W.
md5wheelchar W200011W.
md5whelcrspc W200011W.
md5scooter W200011W.
md5scterinsp W200011W.
fl5cane W200011W.
fl5walker W200011W.
fl5wheelchr W200011W.
fl5whlchrhom W200011W.
fl5scooter W200011W.
fl5scooterhm W200011W.
ss5heringaid W200076W.
ss5hearphone W200011W.
ss5convwradi W200011W.
ss5convquiet W200011W.
ss5glasseswr W200077W.
ss5seewellst W200011W.
ss5seestvgls W200011W.
ss5glasscls W200011W.
ss5othvisaid W200011W.
ss5glrednewp W200011W.
ss5probchswl W200011W.
ss5probspeak W200011W.
ss5painbothr W200011W.
ss5painlimts W200011W.
ss5painmedof W200078W.
ss5painwhe1 RFDK_YN.
ss5painwhe2 RFDK_YN.
ss5painwhe3 RFDK_YN.
ss5painwhe4 RFDK_YN.
ss5painwhe5 RFDK_YN.
ss5painwhe6 RFDK_YN.
ss5painwhe7 RFDK_YN.
ss5painwhe8 RFDK_YN.
ss5painwhe9 RFDK_YN.
ss5painwhe10 RFDK_YN.
ss5painwhe11 RFDK_YN.
ss5painwhe12 RFDK_YN.
ss5painwhe13 RFDK_YN.
ss5probbreat W200011W.
ss5prbbrlimt W200011W.
ss5strnglmup W200011W.
ss5uplimtact W200011W.
ss5lwrbodstr W200011W.
ss5lwrbodimp W200011W.
ss5lowenergy W200011W.
ss5loenlmtat W200011W.
ss5prbbalcrd W200011W.
ss5prbbalcnt W200011W.
fl5deaf W200011W.
fl5blind W200011W.
pc5walk6blks W200011W.
pc5walk3blks W200011W.
pc5up20stair W200011W.
pc5up10stair W200011W.
pc5car20pnds W200011W.
pc5car10pnds W200011W.
pc5geonknees W200011W.
pc5bendover W200011W.
pc5hvobovrhd W200011W.
pc5rechovrhd W200011W.
pc5opnjarwhd W200011W.
pc5grspsmobj W200011W.
cp5memrygood W200051W.
cp5knownspyr W200011W.
cp5chgthink1 W200080W.
cp5chgthink2 W200080W.
cp5chgthink3 W200080W.
cp5chgthink4 W200080W.
cp5chgthink5 W200080W.
cp5chgthink6 W200080W.
cp5chgthink7 W200080W.
cp5chgthink8 W200080W.
cp5memcogpr1 W200011W.
cp5memcogpr2 W200011W.
cp5memcogpr3 W200011W.
cp5memcogpr4 W200011W.
cp5dad8dem DAD8DEM.
cg5speaktosp W200011W.
cg5quesremem W200011W.
cg5reascano1 RFDK_YN.
cg5reascano2 RFDK_YN.
cg5reascano3 RFDK_YN.
cg5reascano4 RFDK_YN.
cg5reascano5 RFDK_YN.
cg5reascano6 RFDK_YN.
cg5reascano7 RFDK_YN.
cg5reascano8 RFDK_YN.
cg5reascano9 RFDK_YN.
cg5ratememry W200051W.
cg5ofmemprob W200078W.
cg5memcom1yr W200082W.
cg5todaydat1 W200083W.
cg5todaydat2 W200083W.
cg5todaydat3 W200083W.
cg5todaydat4 W200083W.
cg5todaydat5 W200083W.
cg5todaydat6 W200083W.
cg5prewrdrcl W200084W.
cg5dwrdlstnm WORDREC.
cg5wrdsrcal1 W200085W.
cg5wrdsrcal2 W200085W.
cg5wrdsrcal3 W200085W.
cg5wrdsrcal4 W200085W.
cg5wrdsrcal5 W200085W.
cg5wrdsrcal6 W200085W.
cg5wrdsrcal7 W200085W.
cg5wrdsrcal8 W200085W.
cg5wrdsrcal9 W200085W.
cg5wrdsrcal10 W200085W.
cg5dwrdimmrc WORDRE_N.
cg5dwrdinone DWRDINON.
cg5dwrdirref DWRDIRRE.
cg5wrdsntlst W200011W.
cg5numnotlst RFDK_F.
cg5probreca1 RFDK_YN.
cg5probreca2 RFDK_YN.
cg5probreca3 RFDK_YN.
cg5probreca4 RFDK_YN.
cg5probreca5 RFDK_YN.
cg5dclkdraw DCLCKSC.
cg5dclkimgcl DCLCKCL.
cg5atdrwclck W200087W.
cg5presidna1 RFDK_YN.
cg5presidna2 RFDK_YN.
cg5presidna3 RFDK_YN.
cg5presidna4 RFDK_YN.
cg5vpname1 RFDK_YN.
cg5vpname2 RFDK_YN.
cg5vpname3 RFDK_YN.
cg5vpname4 RFDK_YN.
cg5wrdsdcal1 W200085W.
cg5wrdsdcal2 W200085W.
cg5wrdsdcal3 W200085W.
cg5wrdsdcal4 W200085W.
cg5wrdsdcal5 W200085W.
cg5wrdsdcal6 W200085W.
cg5wrdsdcal7 W200085W.
cg5wrdsdcal8 W200085W.
cg5wrdsdcal9 W200085W.
cg5wrdsdca10 W200085W.
cg5dwrddlyrc WORDRE_N.
cg5dwrddnone DWRDINON.
cg5dwrddrref DWRDIRRE.
cg5wrdnotlst W200011W.
cg5numwrdnot RFDK_F.
cg5dwrd1rcl RFDK_YN.
cg5dwrd2rcl RFDK_YN.
cg5dwrd3rcl RFDK_YN.
cg5dwrd4rcl RFDK_YN.
cg5dwrd5rcl RFDK_YN.
cg5dwrd6rcl RFDK_YN.
cg5dwrd7rcl RFDK_YN.
cg5dwrd8rcl RFDK_YN.
cg5dwrd9rcl RFDK_YN.
cg5dwrd10rcl RFDK_YN.
cg5dwrd1dly RFDK_YN.
cg5dwrd2dly RFDK_YN.
cg5dwrd3dly RFDK_YN.
cg5dwrd4dly RFDK_YN.
cg5dwrd5dly RFDK_YN.
cg5dwrd6dly RFDK_YN.
cg5dwrd7dly RFDK_YN.
cg5dwrd8dly RFDK_YN.
cg5dwrd9dly RFDK_YN.
cg5dwrd10dly RFDK_YN.
mo5outoft W200089W.
mo5outcane W200090W.
mo5outwalkr W200090W.
mo5outwlchr W200090W.
mo5outsctr W200090W.
mo5outhlp W200011W.
mo5outslf W200092W.
mo5outdif W200093W.
mo5outyrgo W200094W.
mo5outwout W200011W.
mo5oftgoarea W200078W.
mo5oflvslepr W200078W.
mo5insdcane W200090W.
mo5insdwalkr W200090W.
mo5insdwlchr W200090W.
mo5insdsctr W200090W.
mo5oftholdwl W200090W.
mo5insdhlp W200011W.
mo5insdslf W200092W.
mo5insddif W200093W.
mo5insdyrgo W200094W.
mo5insdwout W200011W.
mo5beddev W200090W.
mo5bedhlp W200011W.
mo5bedslf W200092W.
mo5beddif W200093W.
mo5bedwout W200011W.
mo5doutsfdf DOUTSFDF.
mo5doutdevi DOUTDEVI.
mo5douthelp DOUTHELP.
mo5dinsdsfdf DINSDSFD.
mo5dinsddevi DINSDDEV.
mo5dinsdhelp DINSDHLP.
mo5dbedsfdf DBEDSFDF.
mo5dbeddevi DBEDDEVI.
mo5dbedhelp DBEDHELP.
fl5didntleav W200011W.
fl5ntlvrmslp W200011W.
dm5helpmobil W200011W.
dm5helpyrmor W500103W.
dm5yrsgethlp DMHLPYRS.
dm5mthgethlp W200038W.
dm5yrgethlp RFDK_F.
dm5helpstmo W200095W.
dm5helpstyr W200040W.
dm5helpendmo W200095W.
dm5helpendyr W200040W.
dm5nohelp W200096W.
dm5nohelpmos RFDK_F.
dm5lstyrcane W200011W.
dm5caneforyr W500103W.
dm5yrsuscane RFDK_F.
dm5mtfrtcane W200038W.
dm5yrfrtcane RFDK_F.
dm5devstmo SP3019aW.
dm5devstyr RFDK_F.
dm5devendmo SP3019aW.
dm5devendyr RFDK_F.
dm5nodev W200096W.
dm5nodevmos RFDK_F.
dm5mobhelp65 RFDK_YN.
dm5snc65mohl RFDK_YN.
dm5at65uscan RFDK_YN.
dm5snc65uscn RFDK_YN.
dm5dhlpyr DMDHLPYR.
dm5dhlpst DMDHLPST.
dm5dhlpend DMDHLPEN.
dm5dhlpyrs DMHLPYRS.
dm5ddeviyr DMDDEVYR.
dm5ddevist DMDEVST.
dm5ddeviend DMDEVEND.
dm5ddeviyrs DMHLPYRS.
dm5dmohlp NW_MTHS.
dm5dmodev NW_MTHS.
dm5dmohlpgr DMH_GRP.
dm5dmodevgr DMU_GRP.
dmds5dintvl NW_MTHS.
dm5flag DMDS5FLG.
dt5driveyr W200097W.
dt5oftedrive W200078W.
dt5lastdrove W500105W.
dt5mthltdrov W200038W.
dt5yrlstdrov RFDK_F.
dt5mthagodrv RFDK_F.
dt5yragoldrv RFDK_F.
dt5ageltdrov RFDK_F.
dt5avoidriv1 W200098W.
dt5avoidriv2 W200098W.
dt5avoidriv3 W200098W.
dt5avoidriv4 W200098W.
dt5getoplcs1 W200011W.
dt5getoplcs2 W200011W.
dt5getoplcs3 W200011W.
dt5getoplcs4 W200011W.
dt5getoplcs5 W200011W.
dt5getoplcs6 W200011W.
dt5getoplcs7 W200011W.
dt5otfrfamtk W200011W.
fl5drives W200011W.
fl5drvlstyr W200011W.
fl5dneverdrv RFDK_Y.
ha5laun W200099W.
ha5launslf W200011W.
ha5whrmachi1 RFDK_YN.
ha5whrmachi2 RFDK_YN.
ha5whrmachi3 RFDK_YN.
ha5whrmachi4 RFDK_YN.
ha5whrmachi5 RFDK_YN.
ha5whrmachi6 RFDK_YN.
ha5dlaunreas DLAUNREA.
ha5laundif W200093W.
ha5launoft W200102W.
ha5launwout W200011W.
ha5shop W200099W.
ha5shopslf W200011W.
ha5howpaygr1 RFDK_YN.
ha5howpaygr2 RFDK_YN.
ha5howpaygr3 RFDK_YN.
ha5howpaygr4 RFDK_YN.
ha5howpaygr5 RFDK_YN.
ha5howpaygr6 RFDK_YN.
ha5howpaygr7 RFDK_YN.
ha5howgtstr1 RFDK_YN.
ha5howgtstr2 RFDK_YN.
ha5howgtstr3 RFDK_YN.
ha5howgtstr4 RFDK_YN.
ha5howgtstr5 RFDK_YN.
ha5howgtstr6 RFDK_YN.
ha5howgtstr7 RFDK_YN.
ha5howgtstr8 RFDK_YN.
ha5shopcart W200011W.
ha5shoplean W200011W.
ha5dshopreas DSHOPREA.
ha5shopdif W200093W.
ha5shopoft W200102W.
ha5shopwout W200011W.
ha5meal W200099W.
ha5mealslf W200011W.
ha5restamels W200090W.
ha5mealwheel W200090W.
ha5oftmicrow W200090W.
ha5dmealreas DMEALREA.
ha5mealdif W200093W.
ha5mealoft W200102W.
ha5mealwout W200011W.
ha5bank W200099W.
ha5bankslf W200011W.
ha5dbankreas DBANKREA.
ha5bankdif W200093W.
ha5bankoft W200102W.
ha5bankwout W200011W.
ha5money W200011W.
ha5moneyhlp W200011W.
ha5dlaunsfdf DLAUNSFD.
ha5dshopsfdf DSHOPSFD.
ha5dmealsfdf DMEALSFD.
ha5dbanksfdf DBANKSFD.
ha5dmealwhl HA5DWHL.  
ha5dmealtkot HA5DTKO. 
sc5eatdev W200106W.
sc5eatdevoft W200107W.
sc5eathlp W200011W.
sc5eatslfoft W200092W.
sc5eatslfdif W200093W.
sc5eatwout W200011W.
sc5showrbat1 RFDK_YN.
sc5showrbat2 RFDK_YN.
sc5showrbat3 RFDK_YN.
sc5bdevdec W200011W.
sc5prfrshbth W200109W.
sc5scusgrbrs W200090W.
sc5shtubseat W200090W.
sc5bathhlp W200011W.
sc5bathoft W200092W.
sc5bathdif W200093W.
sc5bathyrgo W200102W.
sc5bathwout W200011W.
sc5usvartoi1 W200011W.
sc5usvartoi2 W200011W.
sc5usvartoi3 W200011W.
sc5usvartoi4 W200011W.
sc5toilhlp W200011W.
sc5toiloft W200092W.
sc5toildif W200093W.
sc5toilwout W200011W.
sc5dresoft W200078W.
sc5dresdev W200011W.
sc5dreshlp W200011W.
sc5dresslf W200092W.
sc5dresdif W200093W.
sc5dresyrgo W200102W.
sc5dreswout W200011W.
sc5deatdevi DEATDEVI.
sc5deathelp DEATHELP.
sc5deatsfdf DEATSFDF.
sc5dbathdevi DBATHDEV.
sc5dbathhelp DBATHHEL.
sc5dbathsfdf DBATHSFD.
sc5dtoildevi DTOILDEV.
sc5dtoilhelp DTOILHEL.
sc5dtoilsfdf DTOILSFD.
sc5ddresdevi DDRESDEV.
sc5ddreshelp DDRESHEL.
sc5ddressfdf DDRESSFD.
fl5showering W200011W.
fl5takingbth W200011W.
fl5washingup W200011W.
ds5gethlpeat W200011W.
ds5hlpmrtnyr W500103W.
ds5yrsgethlp DSHLPYRS.
ds5mthgethlp W200038W.
ds5yrmthgethlp RFDK_F.
ds5helpstmo W200095W.
ds5helpstyr W200040W.
ds5helpendmo W200095W.
ds5helpendyr W200040W.
ds5nohelp W200096W.
ds5nohelpmos RFDK_F.
ds5gthptrn65 RFDK_YN.
ds5gthpsin65 RFDK_YN.
ds5dhlpyr DSDHLPYR.
ds5dhlpst DMDHLPST.
ds5dhlpend DSHLPND.
ds5dhlpyrs DSHLPYRS.
ds5dschlp NW_MTHS.
ds5dschlpgr DS_GRP.
ds5flag DMDS5FLG.
mc5meds W200011W.
mc5medstrk W200099W.
mc5medsslf W200011W.
mc5whrgtmed1 RFDK_YN.
mc5whrgtmed2 RFDK_YN.
mc5whrgtmed3 RFDK_YN.
mc5whrgtmed4 RFDK_YN.
mc5howpkupm1 RFDK_YN.
mc5howpkupm2 RFDK_YN.
mc5howpkupm3 RFDK_YN.
mc5medsrem W200090W.
mc5dmedsreas DMEDSREA.
mc5medsdif W200093W.
mc5medsyrgo W200102W.
mc5medsmis W200011W.
mc5havregdoc W200011W.
mc5regdoclyr W200011W.
mc5hwgtregd1 RFDK_YN.
mc5hwgtregd2 RFDK_YN.
mc5hwgtregd3 RFDK_YN.
mc5hwgtregd4 RFDK_YN.
mc5hwgtregd5 RFDK_YN.
mc5hwgtregd6 RFDK_YN.
mc5hwgtregd7 RFDK_YN.
mc5hwgtregd8 RFDK_YN.
mc5hwgtregd9 RFDK_YN.
mc5ansitindr W200011W.
mc5tpersevr1 W200011W.
mc5tpersevr2 W200011W.
mc5tpersevr3 W200011W.
mc5tpersevr4 W200011W.
mc5chginspln W200011W.
mc5anhlpwdec W200011W.
mc5dmedssfdf DMEDSSFD.
pa5vistfrfam W200011W.
pa5hlkepfvst W200011W.
pa5trkpfrvis W200011W.
pa5impvstfam W200114W.
pa5attrelser W200011W.
pa5htkfrrlsr W200011W.
pa5trprrelsr W200011W.
pa5imprelser W200114W.
pa5clbmtgrac W200011W.
pa5hlkpfrclb W200011W.
pa5trprkpfgr W200011W.
pa5imparclub W200114W.
pa5outfrenjy W200011W.
pa5hlkpgoenj W200011W.
pa5trprgoout W200011W.
pa5impouteny W200114W.
pa5workfrpay W200011W.
pa5hlkpfrwrk W200011W.
pa5voltrwork W200011W.
pa5hlkpfrvol W200011W.
pa5prcranoth W200011W.
pa5evrgowalk W200011W.
pa5vigoractv W200011W.
pa5dofavact RFDK_YN.
pa5helmfvact W200115W.
pa5fvactlimyr RFDK_YN.
pa5fvactstill W500123W.
pa5actnwlim RFDK_YN.
pa5actnwlimyr RFDK_YN.
pa5dfavact PA25FMT.
pa1dv2favact PA25FMT.
rh5rehab RFDK_YN.
rh5rehabmo W500124W.
rh5rehabweek W500125W.
rh5rehabsurg RFDK_YN.
rh5surgcond W500126W.
rh5rehabcond W500126W.
rh5funcback RFDK_YN.
rh5funchips RFDK_YN.
rh5funcknees RFDK_YN.
rh5funcfeet RFDK_YN.
rh5funchands RFDK_YN.
rh5funcwrist RFDK_YN.
rh5funcshold RFDK_YN.
rh5funchead RFDK_YN.
rh5funcneck RFDK_YN.
rh5funcarms RFDK_YN.
rh5funclegs RFDK_YN.
rh5funcstom RFDK_YN.
rh5funcmouth RFDK_YN.
rh5funcheart RFDK_YN.
rh5funclung RFDK_YN.
rh5funcos RFDK_YN.
rh5funcnotsp RFDK_YN.
rh5impchew RFDK_YN.
rh5impspeak RFDK_YN.
rh5impspain RFDK_YN.
rh5impbreath RFDK_YN.
rh5impweak RFDK_YN.
rh5impmove RFDK_YN.
rh5impenergy RFDK_YN.
rh5impbal RFDK_YN.
rh5impfall RFDK_YN.
rh5impmemory RFDK_YN.
rh5impnone RFDK_YN.
rh5impbed RFDK_YN.
rh5impwalk RFDK_YN.
rh5impleave RFDK_YN.
rh5impdistnc RFDK_YN.
rh5impclimb RFDK_YN.
rh5impdrive RFDK_YN.
rh5imptransp RFDK_YN.
rh5impnotths RFDK_YN.
rh5impsc RFDK_YN.
rh5imphh RFDK_YN.
rh5impcomp RFDK_YN.
rh5impwork RFDK_YN.
rh5impcare RFDK_YN.
rh5impactiv RFDK_YN.
rh5impactnon RFDK_YN.
rh5devcane RFDK_YN.
rh5devwhlch RFDK_YN.
rh5devramp RFDK_YN.
rh5devstair RFDK_YN.
rh5devtub RFDK_YN.
rh5devtoil RFDK_YN.
rh5deveat RFDK_YN.
rh5devdres RFDK_YN.
rh5devgrab RFDK_YN.
rh5devcomp RFDK_YN.
rh5devcar RFDK_YN.
rh5devother RFDK_YN.
rh5place1 RFDK_YN.
rh5place2 RFDK_YN.
rh5place3 RFDK_YN.
rh5place4 RFDK_YN.
rh5place5 SP5RH7W. 
rh5placelast W500131W.
rh5ability W500132W.
rh5abilimp W500133W.
rh5abilworse W500133W.
rh5rehabnow RFDK_YN.
rh5metgoals RFDK_YN.
rh5metinsur RFDK_YN.
rh5abilnow W500132W.
rh5nowimp W500133W.
rh5nowworse W500133W.
sd5smokedreg RFDK_YN.
sd5smokesnow W200011W.
sd5numcigday NUMCIGS.
sd5agesrtsmk RFDK_F.
sd5agelstsmk RFDK_F.
pe5whhndsign W200116W.
pe5surghdwrt W200011W.
pe5surgyside W200117W.
pe5flruppain W200011W.
pe5sideflrup W200117W.
pe5surgarmsh W200011W.
pe5sidsurgar W200117W.
pe5surgyhips W200011W.
pe5sidhipsrg W200118W.
pe5stndwhold W200011W.
pe5upchbyslf W200011W.
pe5wlkdsself W200011W.
fl5lefthand W200011W.
fl5righthand W200011W.
fl5eiherhand W200011W.
fl5lftgrptst W200011W.
fl5rhtgrptst W200011W.
fl5charstnds W200011W.
fl5balstands W200011W.
fl5wlkingrse W200011W.
ba5dblssadm BA1SS.
ba5dblstadm BA1STAN.
ba5dblftadm BA1TAN.
ba5dblopadm BA1OP.
ba5dblcladm BA1CL.
wa5dwlkadm WA1WLK.
ch5dschradm CH1SCH.
ch5drchradm CH1RSH.
gr5dgripadm GR1GRIP.
wc5dwaistadm WC1WAIST.
pk5dpeakadm PK1PEAK.
ab5datemonth W200038W.
ab5dateyear RFDK_F.
in5strtabhrs RFDK_F.
in5strtabmin RFDK_F.
in5strtmampm A0001AB.
ba5sxsresult PE_RSLT.
ba5blstdsecs RFDK_F.
ba5blstdhndr RFDK_F.
ba5rsn1ssstd RFDK_YN.
ba5rsn2ssstd RFDK_YN.
ba5rsn3ssstd RFDK_YN.
ba5rsn4ssstd RFDK_YN.
ba5rsn9ssstd RFDK_YN.
ba5stdmreslt PE_RSLT.
ba5stdmsecs RFDK_F.
ba5stdmhndr RFDK_F.
ba5rsn1ststd RFDK_YN.
ba5rsn2ststd RFDK_YN.
ba5rsn3ststd RFDK_YN.
ba5rsn4ststd RFDK_YN.
ba5rsn9ststd RFDK_YN.
ba5ftdmreslt PE_RSLT.
ba5ftdmsecs RFDK_F.
ba5ftdmhndr RFDK_F.
ba5rsn1ftstd RFDK_YN.
ba5rsn2ftstd RFDK_YN.
ba5rsn3ftstd RFDK_YN.
ba5rsn4ftstd RFDK_YN.
ba5rsn9ftstd RFDK_YN.
ba51leoreslt PE_RSLT.
ba51leosfsec RFDK_F.
ba51leohndr RFDK_F.
ba5rsn11leo RFDK_YN.
ba5rsn21leo RFDK_YN.
ba5rsn31leo RFDK_YN.
ba5rsn41leo RFDK_YN.
ba5rsn91leo RFDK_YN.
ba51lecreslt PE_RSLT.
ba51lecsfsec RFDK_F.
ba51lechndr RFDK_F.
ba5rsn11lec RFDK_YN.
ba5rsn21lec RFDK_YN.
ba5rsn31lec RFDK_YN.
ba5rsn41lec RFDK_YN.
ba5rsn91lec RFDK_YN.
wa5wlkcorspc A0002WA.
wa5wkaidused A0004WA.
wa5wlkc1rslt PE_RSLT.
wa5wlkc1secs RFDK_F.
wa5wlk1hndr RFDK_F.
wa5rsn11wkc RFDK_YN.
wa5rsn21wkc RFDK_YN.
wa5rsn31wkc RFDK_YN.
wa5rsn41wkc RFDK_YN.
wa5rsn51wkc RFDK_YN.
wa5rsn91wkc RFDK_YN.
wa5wkaidusc2 A0004WA.
wa5wlkc2rslt PE_RSLT.
wa5wlkc2secs RFDK_F.
wa5wlk2hndr RFDK_F.
wa5rsn12wkc RFDK_YN.
wa5rsn22wkc RFDK_YN.
wa5rsn32wkc RFDK_YN.
wa5rsn42wkc RFDK_YN.
wa5rsn92wkc RFDK_YN.
ch5chravail RFDK_YN.
ch5chstcompl A0004CH.
ch5chairheit RFDK_F.
ch5whlchrusd RFDK_YN.
ch5sgchstres PE_RSLT.
ch5armuse A0008CH.
ch5rsn11chs RFDK_YN.
ch5rsn21chs RFDK_YN.
ch5rsn31chs RFDK_YN.
ch5rsn41chs RFDK_YN.
ch5rsn51chs RFDK_YN.
ch5rsn91chs RFDK_YN.
ch52chstrslt PE_RSLT.
ch5chstndsec RFDK_F.
ch5chstdhndr RFDK_F.
ch5chstddone A0014CH.
ch5chstntdn1 RFDK_YN.
ch5chstntdn2 RFDK_YN.
ch5chstntdn3 RFDK_YN.
ch5chstntdn4 RFDK_YN.
ch5chstntdn5 RFDK_YN.
ch5chstntdn9 RFDK_YN.
ch5chstntat1 RFDK_YN.
ch5chstntat2 RFDK_YN.
ch5chstntat3 RFDK_YN.
ch5chstntat4 RFDK_YN.
ch5chstntat9 RFDK_YN.
gr5handtstd1 RGT_LFT.
gr5adjgr1ps3 RFDK_YN.
gr5grp1reslt PE_RSLT.
gr5grp1rdng RFDK_F.
gr5grp1noat1 RFDK_YN.
gr5grp1noat2 RFDK_YN.
gr5grp1noat3 RFDK_YN.
gr5grp1noat4 RFDK_YN.
gr5grp1noat9 RFDK_YN.
gr5handtstd2 RGT_LFT.
gr5adjgr2ps3 RFDK_YN.
gr5grp2reslt PE_RSLT.
gr5grp2rdng RFDK_F.
gr5grp2noat1 RFDK_YN.
gr5grp2noat2 RFDK_YN.
gr5grp2noat3 RFDK_YN.
gr5grp2noat4 RFDK_YN.
gr5grp2noat9 RFDK_YN.
wc5measdiff1 RFDK_YN.
wc5measdiff2 RFDK_YN.
wc5measdiff3 RFDK_YN.
wc5measdiff4 RFDK_YN.
wc5measdiff5 RFDK_YN.
wc5measdiff6 RFDK_YN.
wc5measdiff9 RFDK_YN.
wc5waistrslt PE_RSLT.
wc5wstmsrinc RFDK_F.
wc5wstmsrqrt RFDK_F.
wc5wstbulkcl RFDK_Y.
wc5whomeasur PERSON.
wc5wstpostn STAND.
wc5wstnotat1 RFDK_YN.
wc5wstnotat2 RFDK_YN.
wc5wstnotat3 RFDK_YN.
wc5wstnotat4 RFDK_YN.
wc5wstnotat5 RFDK_YN.
wc5wstnotat9 RFDK_YN.
pk5pkarf1pos STAND.
pk5pkarfl1ef EFFORT.
pk5pkarfl1rs PE_RSLT.
pk5pkarfl1rd RFDK_F.
pk5pk1noatt1 RFDK_YN.
pk5pk1noatt2 RFDK_YN.
pk5pk1noatt3 RFDK_YN.
pk5pk1noatt4 RFDK_YN.
pk5pk1noatt9 RFDK_YN.
pk5paf2posit STAND.
pk5pkarfl2ef EFFORT.
pk5pkarfl2rs PE_RSLT.
pk5pkarfl2rd RFDK_F.
pk5pk2noatt1 RFDK_YN.
pk5pk2noatt2 RFDK_YN.
pk5pk2noatt3 RFDK_YN.
pk5pk2noatt4 RFDK_YN.
pk5pk2noatt9 RFDK_YN.
cl5endtimhrs RFDK_F.
cl5endtimmin RFDK_F.
cl5endtmampm A0001AB.
r5dnhatssppb SPPB.
r5dnhatsbasc QUARTILE.
r5dnhatswksc QUARTILE.
r5dnhatschsc QUARTILE.
r5dnhatsgrav QUARTILE.
r5dnhatsgrb QUARTILE.
r5dnhatspkav QUARTILE.
r5dnhatspkb QUARTILE.
r5dsppbmiss SPPB_MIS.
r5dorigsppb RFDK_F.
r5dorigbasc RFDK_F.
r5dorigwksc RFDK_F.
r5dorigchsc RFDK_F.
hw5currweigh RFDK_F.
hw5weighat50 RFDK_F.
hw5lst10pnds W200011W.
hw5trytolose W200011W.
hw5howtallft RFDK_F.
hw5howtallin RFDK_F.
hw5tal50feet RFDK_F.
hw5tal50inch RFDK_F.
el5borninus RFDK_YN.
el5hlthchild W200051W.
el5fingrowup W500137W.
el5lvbhpar15 RFDK_YN.
el5lvwmofaor W500010W.
el5higstschl W200005W.
el5mothalive W200011W.
el5fathalive W200011W.
el5dsameres Locat15w.
el5dage2us dage2us.
rl5condspanh RFDK_YN.
rl5spkothlan RFDK_YN.
rl5unspokeng W500142W.
rl5spkengwel W500142W.
rl5dracehisp RACEHISP.
va5serarmfor RFDK_YN.
va5memnatgrd RFDK_YN.
va5disability RFDK_YN.
wb5offelche1 W200078W.
wb5offelche2 W200078W.
wb5offelche3 W200078W.
wb5offelche4 W200078W.
wb5truestme1 W200127W.
wb5truestme2 W200127W.
wb5truestme3 W200127W.
wb5truestme4 W200127W.
wb5ageyofeel RFDK_F.
wb5agrwstmt1 W200127W.
wb5agrwstmt2 W200127W.
wb5agrwstmt3 W200127W.
ip5covmedcad W200011W.
ip5otdrugcov W200011W.
ip5mgapmedsp W200011W.
ip5cmedicaid W200011W.
ip5covtricar W200011W.
ip5nginslast W200096W.
ip5nginsnurs W200011W.
ip5typcarco1 RFDK_YN.
ip5typcarco2 RFDK_YN.
ip5typcarco3 RFDK_YN.
ip5paypremms W200129W.
ip5longhadpl W500147W.
ip5numyears RFDK_F.
ip5agepurpol RFDK_F.
lf5workfpay W200131W.
lf5abstlstwk W200131W.
lf5wrkplstmn W200011W.
lf5mrthnonjb W200011W.
lf5hrswkwork SP5LF5W.
lf5hrwrkltwk RFDK_F.
lf5hrwrklstw RFDK_F.
lf5oftpaid W200132W.
lf5lstpaychk W500150W.
lf5pychkamnt RFDK_F.
lf5perhrpay RFDK_F.
lf5perdaypay RFDK_F.
lf5ernfrmwrk RFDK_F.
lf5occupaton W500151W.
lf5doccpctgy occ_code.
lf5diffwrknw W500152W.
lf5doccup OCC_CODE.
lf5huswifwrk W200011W.
lf5huwpaearn RFDK_F.
hp5ownrentot W200133W.
hp5mrtpadoff W200134W.
hp5mthlymort RFDK_F.
hp5mortpaymt W500135W.
hp5whnpayoff W200136W.
hp5amtstlowe RFDK_F.
hp5amoutowed W200137W.
hp5homevalue RFDK_F.
hp5homvalamt W200138W.
hp5payrent W200011W.
hp5rentamt RFDK_F.
hp5rentamout W500135W.
hp5sec8pubsn W200011W.
ia5recsspa1 RFDK_YN.
ia5recsspa2 RFDK_YN.
ia5recsspa3 RFDK_YN.
ia5howrecssp W500160W.
ia5recssils1 RFDK_YN.
ia5recssils2 RFDK_YN.
ia5recssils3 RFDK_YN.
ia5rvapayls1 RFDK_YN.
ia5rvapayls2 RFDK_YN.
ia5rvapayls3 RFDK_YN.
ia5penjobou1 RFDK_YN.
ia5penjobou2 RFDK_YN.
ia5penjobou3 RFDK_YN.
ia5iraothac1 RFDK_YN.
ia5iraothac2 RFDK_YN.
ia5iraothac3 RFDK_YN.
ia5mutfdstk1 RFDK_YN.
ia5mutfdstk2 RFDK_YN.
ia5mutfdstk3 RFDK_YN.
ia5mutfdstk4 RFDK_YN.
ia5ownbond1 RFDK_YN.
ia5ownbond2 RFDK_YN.
ia5ownbond3 RFDK_YN.
ia5ownbond4 RFDK_YN.
ia5bnkacccd1 RFDK_YN.
ia5bnkacccd2 RFDK_YN.
ia5bnkacccd3 RFDK_YN.
ia5bnkacccd4 RFDK_YN.
ia5bnkacccd5 RFDK_YN.
ia5bnkacccd6 RFDK_YN.
ia5bnkacccd7 RFDK_YN.
ia5bnkacccd8 RFDK_YN.
ia5bnkacccd9 RFDK_YN.
ia5bnkaccc10 RFDK_YN.
ia5bnkaccc11 RFDK_YN.
ia5bnkaccc12 RFDK_YN.
ia5realestt1 RFDK_YN.
ia5realestt2 RFDK_YN.
ia5realestt3 RFDK_YN.
ia5realestt4 RFDK_YN.
ia5ssrrpymnt W500165W.
ia5ssrrjtamt RFDK_F.
ia5ssrrjtest W500166W.
ia5ssrrspamt RFDK_F.
ia5ssrrspest W500167W.
ia5ssrrptamt RFDK_F.
ia5ssrrptest W500167W.
ia5ssipymnt W500165W.
ia5ssijtamt RFDK_F.
ia5ssijtest W500168W.
ia5ssispamt RFDK_F.
ia5ssispest W500169W.
ia5ssiptamt RFDK_F.
ia5ssiptest W500169W.
ia5vapymnt W500165W.
ia5vajtamt RFDK_F.
ia5vajtest W500170W.
ia5vaspamt RFDK_F.
ia5vaspest W500171W.
ia5vaptamt RFDK_F.
ia5vaptest W500171W.
ia5penpymt W500165W.
ia5penjtamt RFDK_F.
ia5penjtest W500172W.
ia5penspamt RFDK_F.
ia5penspest W500173W.
ia5penptamt RFDK_F.
ia5penptest W500173W.
ia5retworth W500165W.
ia5retjtwrt RFDK_F.
ia5retjtest W500174W.
ia5retspwrt RFDK_F.
ia5retspest W500175W.
ia5retptwrt RFDK_F.
ia5retptest W500175W.
ia5rtlmwdrw W500165W.
ia5rtlmjtwdr RFDK_F.
ia5rtlmjtest W500176W.
ia5rtlmspwdr RFDK_F.
ia5rtlmspest W500177W.
ia5rtlmptwdr RFDK_F.
ia5rtlmptest W500177W.
ia5rtyrwdrw W500165W.
ia5rtyrjtamt RFDK_F.
ia5rtyrjtest W500178W.
ia5rtyrspamt RFDK_F.
ia5rtyrspest W500179W.
ia5rtyrptamt RFDK_F.
ia5rtyrptest W500179W.
ia5skbdwrth W500165W.
ia5skbdjtwrt RFDK_F.
ia5skbdjtest W500180W.
ia5bndjtest W500181W.
ia5skbdspwrt RFDK_F.
ia5skbdspest W500182W.
ia5bndspest W500183W.
ia5skbdptwrt RFDK_F.
ia5skbdptest W500182W.
ia5bndptest W500183W.
ia5bkcdwrth W500165W.
ia5bkcdjtwrt RFDK_F.
ia5bkcdjtest W500184W.
ia5bnkjtest W500185W.
ia5bkcdspwrt RFDK_F.
ia5bkcdspest W500186W.
ia5bnkspest W500187W.
ia5bkcdptwrt RFDK_F.
ia5bkcdptest W500186W.
ia5bnkptest W500187W.
ia5itdvinc W500165W.
ia5itdvjtamt RFDK_F.
ia5itdvjtest W500188W.
ia5itdvspamt RFDK_F.
ia5itdvspest W500189W.
ia5itdvptamt RFDK_F.
ia5itdvptest W500189W.
ia5brewrt W500165W.
ia5brejtwrt RFDK_F.
ia5brejtest W500190W.
ia5brespwrt RFDK_F.
ia5brespest W500191W.
ia5breptwrt RFDK_F.
ia5breptest W500191W.
ia5breiinc W500165W.
ia5breijtamt RFDK_F.
ia5breijtest W500192W.
ia5breispamt RFDK_F.
ia5breispest W500193W.
ia5breiptamt RFDK_F.
ia5breiptest W500193W.
ia5totinc RFDK_F.
ia5toincimf RFDK_I.
ia5toincim1 RFDK_F.
ia5toincim2 RFDK_F.
ia5toincim3 RFDK_F.
ia5toincim4 RFDK_F.
ia5toincim5 RFDK_F.
ia5toincesjt W500194W.
ia5eincimjf RFDK_I.
ia5eincimj1 W500194W.
ia5eincimj2 W500194W.
ia5eincimj3 W500194W.
ia5eincimj4 W500194W.
ia5eincimj5 W500194W.
ia5toincessg W500195W.
ia5eincimsf RFDK_I.
ia5eincims1 W500195W.
ia5eincims2 W500195W.
ia5eincims3 W500195W.
ia5eincims4 W500195W.
ia5eincims5 W500195W.
co5owncartrv RFDK_YN.
co5manyvhcls RFDK_F.
co5valuevehi RFDK_F.
co5vehivalue W500196W.
ew5pycredbal W200139W.
ew5crecardeb W200140W.
ew5credcdmed W200011W.
ew5amtcrdmed W200141W.
ew5medpaovtm W200011W.
ew5ampadovrt W200142W.
ew5finhlpfam W200011W.
ew5whohelfi1 RFDK_YN.
ew5whohelfi2 RFDK_YN.
ew5atchhelyr W200142W.
ew5fingftfam W200011W.
ew5whregoth1 RFDK_YN.
ew5whregoth2 RFDK_YN.
ew5whregoth3 RFDK_YN.
ew5amthlpgiv W200142W.
ew5progneed1 W200011W.
ew5progneed2 W200011W.
ew5progneed3 W200011W.
ew5mealskip1 W200011W.
ew5mealskip2 W200146W.
ew5nopayhous W200011W.
ew5nopayutil W200011W.
ew5nopaymed W200011W.
ls5evdayact1 W500209W.
ls5evdayact2 W500209W.
ls5evdayact3 W500209W.
ls5evdayact4 W500209W.
ls5evdayact5 W500209W.
ls5evdayact6 W500209W.
ls5evdayact7 W500209W.
ls5evdayact8 W500209W.
ls5ableto1 RFDK_YN.
ls5ableto2 RFDK_YN.
ls5ableto3 RFDK_YN.
ls5ableto4 RFDK_YN.
ls5ableto5 RFDK_YN.
ls5ableto6 RFDK_YN.
ls5ableto7 RFDK_YN.
ls5diskefrm1 RFDK_YN.
ls5diskefrm2 RFDK_YN.
ls5diskefrm3 RFDK_YN.
ls5diskefrm4 RFDK_YN.
ls5diskefrm5 RFDK_YN.
ls5diskefrm6 RFDK_YN.
ls5diskefrm7 RFDK_YN.
ir5intlang I200003W.
ir5spattitud I200005W.
ir5undrstand I200006W.
ir5sppresent I200008W.
ir5spnotprs1 RFDK_YN.
ir5spnotprs2 RFDK_YN.
ir5spnotprs3 RFDK_YN.
ir5spnotprs4 RFDK_YN.
ir5spnotprs5 RFDK_YN.
ir5spnotprs6 RFDK_YN.
ir5intvwhlp I200010W.
ir5prsnhlp1 RFDK_YN.
ir5prsnhlp2 RFDK_YN.
ir5prsnhlp3 RFDK_YN.
ir5prsnhlp4 RFDK_YN.
ir5prsnhlp5 RFDK_YN.
ir5prsnhlp6 RFDK_YN.
ir5prsnhlp91 RFDK_YN.
ir5demolang1 I200013W.
ir5sessions I200002W.
ir5sessrsn1 RFDK_YN.
ir5sessrsn2 RFDK_YN.
ir5sessrsn3 RFDK_YN.
ir5sessrsn91 RFDK_YN.
ir5conhomapt I200016W.
ir5insidhome I200002W.
ir5condihom1 I200002W.
ir5condihom2 I200002W.
ir5condihom3 I200002W.
ir5condihom4 I200002W.
ir5condihom5 I200002W.
ir5clutterr1 I200017W.
ir5clutterr2 I200017W.
ir5areacond1 I200018W.
ir5areacond2 I200018W.
ir5areacond3 I200018W.
ir5condhome1 I200019W.
ir5condhome2 I200019W.
ir5condhome3 I200019W.
ir5condhome4 I200019W.
ir5condhome5 I200019W.
ir5condhome6 I200019W.
fq5dfacdescr F200006W.
fq5dosfacd dosfacd.
fq5prtlivnam F200007W.
fq5dfacarea F200008W.
fq5dosfaca dosfaca.
fq5assdnrsng F200009W.
fq5othrlevls F200007W.
fq5whotlevl1 RFDK_YN.
fq5whotlevl2 RFDK_YN.
fq5whotlevl3 RFDK_YN.
fq5whotlevl4 RFDK_YN.
fq5whotlevl5 RFDK_YN.
fq5servaval1 F200011W.
fq5servaval2 F200011W.
fq5servaval3 F200011W.
fq5servaval4 F200011W.
fq5servaval5 F200011W.
fq5servaval6 F200011W.
fq5servaval7 F200011W.
fq5servaval10 F200011W.
fq5servaval11 F200011W.
fq5servaval8 F200011W.
fq5servaval9 F200011W.
fq5servaval12 F200011W.
fq5servaval13 F200011W.
fq5paysourc1 RFDK_F.
fq5paysourc2 RFDK_F.
fq5paysourc3 RFDK_F.
fq5paysourc4 RFDK_F.
fq5paysourc5 RFDK_F.
fq5paysourc6 RFDK_F.
fq5totalpaym F200007W.
fq5mnthlyamt RFDK_F.
fq5primpayer F200012W.
fq5govsource F200007W.
fq5dlocsp D_LOCSP.;

/* Section #4 - Label assignment statement   */
label spid="NHATS SAMPLED PERSON ID"
r5dcontnew="R5 D CONTINUING OR NEW SAMPLE IN R5"
r5dlmlint="R5 D LAST MTH LIFE INTVW DONE"
r5dresid="R5 D RESIDENTIAL CARE STATUS"
r4dresid="R4 D RESIDENTIAL CARE STATUS"
r3dresid="R3 D RESIDENTIAL CARE STATUS"
r2dresid="R2 D RESIDENTIAL CARE STATUS"
r1dresid="R1 D RESIDENTIAL CARE STATUS"
r5dresidlml="R5 D LAST MTH LIFE RESIDNCE"
r5breakoffst="R5 CASE BREAKOFF STATUS"
r5breakoffqt="R5 CASE BREAKOFF QUESTION"
fl5newsample="R5 F SP ADDED IN ROUND 5"
is5resptype="R5 IS2 TYPE OF RESPONDENT"
is5reasnprx1="R5 IS2A PROXY REAS SP DEMENTIA"
is5reasnprx2="R5 IS2A PROXY REAS SP ILL"
is5reasnprx3="R5 IS2A PRXY REAS SP SPCH IMPAIR"
is5reasnprx4="R5 IS2A PRXY REAS SP HEAR IMPAIR"
is5reasnprx5="R5 IS2A PROXY REAS LANG BARRIER"
is5reasnprx6="R5 IS2A PROXY REAS TEMP UNAVAIL"
is5reasnprx7="R5 IS2A PROXY REAS DECEASED"
is5reasnprx9="R5 IS2A PROXY REAS OTHER"
is5tempres="R5 IS2B2 TEMPORARY RESIDENCE"
r5dgender="R5 D GENDER OF SP"
r5d2intvrage="R5 D SP CAT AGE AT INTVW"
is5prxyrelat="R5 IS9 PROXY RELATIONSHIP TO SP"
is5prxygendr="R5 IS10 PROXY GENDER"
is5famrrutin="R5 IS11 FAMILRTY SP DAILY ROUTIN"
is5proxlivsp="R5 IS11A PROXY LIVES W SP"
is5dproxyid="R5 D PROXY OPID"
fl5spdied="R5 F SP DIED PRIOR TO R5  "
re5spadrsnew="R5 RE4F SP ADDRESS SAME OR DIFF"
re5intplace="R5 RE7 SP INT AT PLACE OF RES"
re5newstrct="R5 RE8 NEW RESID PHYS STRUC IN R5"
re5newblgfl="R5 RE9 NEW RESID BLDG FLOORS IN R5 "
re5mthmove="R5 RE10 MONTH MOVED NEW ADDRESS "
re5yearmove="R5 RE10B YEAR MOVED NEW ADDRESS "
re5placedec="R5 RE11 CARE AT NEW RESID PLACE SP DIED"
re5alonedec="R5 RE12 LIVED ALONE AT DEATH"
re5dresistrct="R5 D RESIDNCE PHYSICAL STRCTUR"
re5dbldg="R5 D SP BLDG MORE THAN ONE FLOOR"
re5dcensdiv="R5 D SP CENSUS DIVISION"
re5dresnew="R5 D NEW RESIDENCE SINCE LAST INT"
fl5structure="R5 F RE STRUCTURE OF SP DWELLING"
fl5resnew="R5 F RE NEW RESIDENCE ROUTING FLAG"
fl5facility="R5 F RE ROUTING FLAG FROM RE4f HT3 5 6 7"
fl5hotype="R5 F RE HT TYPE OF HOME"
fl5retirecom="R5 F RE HT SP LIVES IN RETIREMT COM"
pd5placedied="R5 PD3 PLACE OF DEATH"
pd5homedied="R5 PD3B SP OR OTHER HOME DIED"
pd5hospdied="R5 PD3C HOSPITAL UNIT DIED"
pd5hospice1="R5 PD3D HOSPICE AT NURSING HOME"
pd5hospice2="R5 PD3E HOSPICE OTHER PLACE"
pd5stayunit="R5 PD4 LENGTH OF STAY UNIT"
pd5staydays="R5 PD4A LENGTH OF STAY DAYS"
pd5staywks="R5 PD4B LENGTH OF STAY WEEKS"
pd5staymths="R5 PD4C LENGTH OF STAY MONTHS"
pd5stayyrs="R5 PD4D LENGTH OF STAY YEARS"
pd5staymthpl="R5 PD4E LENGTH OF STAY MTH PLUS"
pd5placepre="R5 PD5 PLACE PRE HOSP HOSPICE NH"
pd5hospcelml="R5 PD5B HOSPICE CARE IN LAST MTH"
pd5alert="R5 PD6 ALERT IN LAST MONTH"
pd5outbed="R5 PD7 GET OUT OF BED IN LST MTH"
r5d2deathage="R5 D SP CAT AGE AT DEATH"
fl5notalert="R5 F LML NOT ALERT"
fl5notmobile="R5 F LML NOT MOBILE"
lm5pain="R5 LM1 PAIN IN LAST MONTH"
lm5painhlp="R5 LM1A GET HELP WITH PAIN"
lm5painhlpam="R5 LM1B PAIN HELP AMOUNT"
lm5bre="R5 LM2 BREATHING TROUBLE"
lm5brehlp="R5 LM2A GET HELP WITH BREATHING"
lm5brehlpam="R5 LM2B BREATHING HELP AMOUNT"
lm5sad="R5 LM3 ANXIOUS OR SAD LAST MONTH"
lm5sadhlp="R5 LM3A ANXIOUS SAD GET HELP FOR"
lm5sadhlpam="R5 LM3B ANXIOUS SAD HELP AMOUNT"
lm5caredecis="R5 LM4 DEC ABOUT CARE WO INPUT"
lm5carenowan="R5 LM5 DEC ABOUT CARE NOT WANTED"
lm5perscare="R5 LM6 PERSONAL CARE NEEDS MET"
lm5respect="R5 LM7 TREATED WITH RESPECT"
lm5informed="R5 LM8 INFORMED ABOUT CONDITION"
lm5doctor="R5 LM9 MORE THAN ONE DOCTOR"
lm5docclear="R5 LM9A CLEAR DOCTOR IN CHARGE"
lm5relg="R5 LM10 TALK RELIGIOUS BELIEFS"
lm5relgamt="R5 LM10A RELIGIOUS BLIEF CONTACT"
lm5ratecare="R5 LM11 HOW RATE CARE"
hc5health="R5 HC1 OVERALL HEALTH CONDITION"
hc5disescn1="R5 HC2 SP HAD HEART ATTACK"
hc5disescn2="R5 HC2 SP HAS HEART DISEASE"
hc5disescn3="R5 HC2 SP HAS HIGH BLOOD PRESS"
hc5disescn4="R5 HC2 SP HAS ARTHRITIS"
hc5disescn5="R5 HC2 SP HAS OSTEOPOROSIS"
hc5disescn6="R5 HC2 SP HAS DIABETES"
hc5disescn7="R5 HC2 SP HAS LUNG DISEASE"
hc5disescn8="R5 HC2 SP HAD STROKE"
hc5disescn9="R5 HC2 SP HAS DEMENTIA OR ALZH"
hc5disescn10="R5 HC2 SP HAS CANCER"
hc5cancerty1="R5 HC3 SP HAD SKIN CANCER"
hc5dementage="R5 HC4 AGE TOLD HAD DEMENTIA"
hc5brokebon1="R5 HC5A SP BROKEN OR FRACT HIP"
hc5brokebon2="R5 HC5B SP OTHR BRKN FRACT BONE"
hc5serdisill="R5 HC6 SP OTHR SER DIS ILLNES"
hc5hosptstay="R5 HC7 SP HOSP STAY LAST 12MOS "
hc5hosovrnht="R5 HC8 SP NUM OF HOSP STAYS"
hc5kneesurg="R5 HC9A HAD KNEE SURGERY"
hc5knesrgyr="R5 HC9B KNEE SURGERY IN 12 MNTHS"
hc5ageknesur="R5 HC9C AGE AT LAST KNEE SURGERY"
hc5hipsurg="R5 HC10A HIP REPAIR OR REPLACMNT"
hc5hipsrgyr="R5 HC10B HIP SURG IN 12 MNTHS"
hc5agehipsur="R5 HC10C AGE AT LAST HIP SURGERY"
hc5catarsurg="R5 HC11A HAD CATARACT SURGERY"
hc5catrsrgyr="R5 HC11B CATER SURG IN 12 MNTHS"
hc5agecatsur="R5 HC11C AGE AT LAST CATRCT SURG"
hc5bckspnsur="R5 HC12A HAD BACK OR SPINE SURGR"
hc5backsrgyr="R5 HC12B BCK SPNE SURGR 12 MNTHS"
hc5agebcksrg="R5 HC12C AGE AT LAST BACK SURGRY"
hc5heartsurg="R5 HC13A HAD HEART SURGERY"
hc5hartsrgyr="R5 HC13B HEART SURGERY 12 MONTHS"
hc5agehrtsrg="R5 HC13C AGE LAST HEART SURGERY"
hc5fllsinmth="R5 HC14 FALL DOWN IN LAST MONTH"
hc5worryfall="R5 HC15 WORRIED ABOT FALLNG DOWN"
hc5worrylimt="R5 HC16 WORRY EVR LIMT ACTIVTIES"
hc5faleninyr="R5 HC17 FALLEN DOWN IN 12 MONTHS"
hc5multifall="R5 HC18 FALLEN DWN MORE THN ONCE"
hc5depresan1="R5 HC19A SP LITTLE INTERST PLEAS"
hc5depresan2="R5 HC19B SP DOWN DEPRES HOPELESS"
hc5depresan3="R5 HC19C SP NERVOUS ANXIOUS"
hc5depresan4="R5 HC19D SP UNABLE TO STOP WORRY"
hc5aslep30mn="R5 HC20 OVER 30 MIN FALL ASLEEP"
hc5trbfalbck="R5 HC21 TROBLE FALLNG BCK ASLEEP"
hc5sleepmed="R5 HC22 OFTN MEDICATE HELP SLEEP"
ht5longlived="R5 HT1 HOW LONG LIVED THERE"
ht5mthslived="R5 HT1A MNTHS IF LESS THAN 1 YR"
ht5yrslived="R5 HT1B YEARS LIVED AT ADDRESS"
ht5longer5yr="R5 HT2 LIVED HERE 5 YRS OR LNGER"
ht5placedesc="R5 HT3 PLACE BEST DESCRIPTION"
ht5retiresen="R5 HT4 RETIRMNT CMMTY SEN HOUSIN"
ht5diffareun="R5 HT5 DIFF AREAS UNITS TO MOVE"
ht5helpmedbd="R5 HT6 HELP W MEDS BATH DRESSING"
ht5meals="R5 HT7 MEALS FOR RESIDENTS"
ht5spacename="R5 HT10 NAME OF LIVING SPACE"
se5servcoff1="R5 SE1 FAC SERVICES MEALS"
se5servcoff2="R5 SE1 FAC SERVICES HELP W RX"
se5servcoff3="R5 SE1 FAC SERV HELP BATH DRESS"
se5servcoff4="R5 SE1 FAC SERVICES LAUNDRY"
se5servcoff5="R5 SE1 FAC SERVICES HOUSEKEEP"
se5servcoff6="R5 SE1 FAC SERV VAN TO DOCTOR"
se5servcoff7="R5 SE1 FAC SRV VAN TO STORE EVNT"
se5servcoff10="R5 SE1 FAC SERV FITNESS CTR"
se5servcoff11="R5 SE1 FAC SERV WALKING AREA"
se5servcoff8="R5 SE1 FAC SERV RECREATIONAL FAC"
se5servcoff9="R5 SE1 FAC SERV SOCIAL EVENTS"
se5servcoff12="R5 SE1 FAC SERV ONSITE HEALTH"
se5servcoff13="R5 SE1 FAC SERV MED EMERGENCY SYSTEM"
se5servused1="R5 SE2 SERVS USED MEALS"
se5servused2="R5 SE2 SERVS USED HELP W RX"
se5servused3="R5 SE2 SERVS USED HLP BATH DRESS"
se5servused4="R5 SE2 SERVS USED LAUNDRY"
se5servused5="R5 SE2 SERVS USED HOUSEKEEPING"
se5servused6="R5 SE2 SERVS USED VAN TO DOCTOR"
se5servused7="R5 SE2 SERVS USED VAN TO STORE"
se5servused10="R5 SE2 SERVS USED FITNESS CTR"
se5servused11="R5 SE2 SERVS USED WALKING AREA"
se5servused8="R5 SE2 SERVS USED RECREATION FAC"
se5servused9="R5 SE2 SERVS USED SOCIAL EVENTS"
se5servused12="R5 SE2 SERVS USED ONSITE HEALTH"
se5servused13="R5 SE2 SERVS USED MED EMERGENCY SYSTEM"
se5payservi1="R5 SE3 PAYMENT FOR SERV MEALS"
se5payservi2="R5 SE3 PAYMENT FOR SERV HLP W RX"
se5payservi3="R5 SE3 PAY FR SERV HLP BATH DRSS"
se5payservi4="R5 SE3 PAYMENT FOR SERV LAUNDRY"
se5payservi5="R5 SE3 PAYMNT FOR SERV HOUSEKEEP"
se5payservi6="R5 SE3 PAYMNT FR SERV VAN TO DOC"
se5payservi7="R5 SE3 PAY FOR SERV VAN TO STORE"
se5payservi10="R5 SE3 PAY FOR SERV FITNESS CTR"
se5payservi11="R5 SE3 PAY FOR SERV WALKING AREA"
se5payservi8="R5 SE3 PAY FOR SERV RECREATION"
se5payservi9="R5 SE3 PAY FOR SERV SOCIAL EVNTS"
se5payservi12="R5 SE3 PAY FOR SERV ONSITE HEALTH"
se5payservi13="R5 SE3 PAY FOR SERV MED EMERGENCY SYSTEM"
hh5marchange="R5 HH1A MARITAL STATUS CHANGE"
hh5martlstat="R5 HH1 MARITAL STATUS CHANGE OR NEW"
hh5yrendmarrnew="R5 HH2B YR MARR END NEW SAMPLE"
hh5yrendmarr="R5 HH2C YR MARR END OR SPS PASS"
hh5yrsmarliv="R5 HH3 YEARS MARR OR LIV TOGTEHR"
hh5newspoprt="R5 HH4A1 SPOUSE PRTNR SAME OR DIFF"
hh5spgender="R5 HH5 NEW R5 SPOU PART GENDER"
hh5dspageall="R5 D SPOU PAR AGE UPDATE AND NEW"
hh5spouseduc="R5 HH9 NEW R5 SPOU PART HIGH EDUC"
hh5spoupchlp="R5 HH10 SPOUS NEED PERS CARE HLP"
hh5livwthspo="R5 HH11 LIVE WITH SPOUSE PARTNER"
hh5placekind="R5 HH12 KIND OF PLACE LIVE IN"
hh5othlvhere="R5 HH13B ANYONE ELSE LIVE HERE"
hh5dmarstat="R5 D MARITAL STATUS AT R5"
hh5dlvngarrg="R5 D LIVING ARRANGEMENT"
hh5dhshldnum="R5 D TOTAL NUMBER IN HOUSEHOLD"
hh5dhshldchd="R5 D TOTAL CHILDREN IN HOUSEHOLD"
hh5dspouseid="R5 D SPOUSE ID"
cs5sistrsnum="R5 CS14 NUMBER OF LIVING SISTERS"
cs5brthrsnum="R5 CS15 NUMBER OF LIVNG BROTHERS"
cs5dnumchild="R5 D NUMBER OF CHILDREN"
cs5dnmstpchd="R5 D NUMBER OF STEP CHILDREN"
cs5dnumdaugh="R5 D NUMBER OF DAUGHTERS"
cs5dnumson="R5 D NUMBER OF SONS"
sn5dnumsn="R5 D NUMBER IN SOCIAL NETWORK"
fl5noonetalk="R5 F SN SP HAS NO ONE TO TALK TO"
ho5entrstair="R5 HO1 ENTRANCE STAIRS OUTSIDE"
ho5entrccomn="R5 HO2 ENTRANCE COMMON OR PRIVAT"
ho5entrnramp="R5 HO3 RAMP AT ENTRANCE"
ho5bldgamen1="R5 HO4A NEW RES BLDG HAS ELEVATOR"
ho5bldgamen2="R5 HO4B NEW RES BLDG STAIR LIFT GLIDE"
ho5bldgamen3="R5 HO4C NEW RES BLDG COMMN SPACE MEALS"
ho5bldgamen4="R5 HO4D NEW RES BLDG SPACE SOCIAL EVT"
ho5levelsflr="R5 HO5 NUMBR OF LEVELS OR FLOORS"
ho5homeamen1="R5 HO8A BED KITCHN BATH SAME FLR"
ho5homeamen2="R5 HO8B HOME HAS ELEVATOR"
ho5homeamen3="R5 HO8C HOME HAS STAIR LFT GLIDE"
ho5bathprivt="R5 HO10 NEW FAC RES PRIV BATH"
ho5bathamen1="R5 HO11A BATH HAS BATHTUB"
ho5bathamen2="R5 HO11B BATH HAS SHOWER STALL"
ho5bathamen3="R5 HO11C BATH GRAB BAR IN SHOWER"
ho5bathamen4="R5 HO11D BATH SEAT FR SHOWER TUB"
ho5bathamen5="R5 HO11E BATH RAISED TOILET SEAT"
ho5bathamen6="R5 HO11F BATH GRAB BARS TOILET"
ho5bathamen7="R5 HO11G BATH MED EMERGNCY SYSTM"
ho5kitchnprv="R5 HO12 NEW FAC RES PRIV KITCHEN"
ho5kitchncom="R5 HO13 NEW FAC RES COMMON KITCHEN"
ho5microwave="R5 HO14 USE OF MICROWAVE"
ho5dbldg1="R5 D BLDG HAS ELEVATOR"
ho5dbldg2="R5 D BLDG HAS STAIR LIFT GLIDE"
ho5dbldg3="R5 D BLDG HAS COMMN SPACE MEALS"
ho5dbldg4="R5 D BLDG HAS SPACE SOCIAL EVENT"
ho5dbathprvt="R5 D FAC HAS PRIVATE BATH"
ho5dkitchnpr="R5 D FAC HAS PRIV KITCHEN"
ho5dkitchnco="R5 D FAC HAS COMMON KITCHEN"
fl5bathgrbbr="R5 F HO SPS BATH HAS GRAB BARS"
fl5bathseat="R5 F HO SPS BATH HAS SEAT"
fl5raisedtlt="R5 F HO SP HAS RAISED TOILET"
fl5tltgrbbr="R5 F HO SP TOILET HAS GRAB BARS"
em5modhere1="R5 EM1 NEW RES ALL ITEMS HERE"
em5addlstyr1="R5 EM2A RAMP ADDED"
em5addlstyr2="R5 EM2B ELEVATOR ADDED"
em5addlstyr3="R5 EM2C STR LIFT ADDED"
em5addlstyr4="R5 EM2D SHWR GRABBAR ADDED"
em5addlstyr5="R5 EM2E BATHSEAT ADDED"
em5addlstyr6="R5 EM2F TOILETSEAT ADDED"
em5addlstyr7="R5 EM2G TOILET GRABBARS ADDED"
em5payyufam1="R5 EM3A SP PAID FOR RAMP"
em5payyufam2="R5 EM3B SP PAID FOR ELEVATOR"
em5payyufam3="R5 EM3C SP PAID STAIR LFT GLIDE"
em5payyufam4="R5 EM3D SP PAID SHOWER GRABBAR"
em5payyufam5="R5 EM3E SP PAID SHOWER SEAT"
em5payyufam6="R5 EM3F SP PAID RAISD TOILT SEAT"
em5payyufam7="R5 EM3G SP PAID TOILET GRABBARS"
em5paydevce1="R5 EM4A SP PAID FOR VISION AIDS"
em5paydevce2="R5 EM4B SP PAID FOR HEARING AID"
em5paydevce3="R5 EM4C SP PAID FOR CANE"
em5paydevce4="R5 EM4D SP PAID FOR WALKER"
em5paydevce5="R5 EM4E SP PAID FOR WHEELCHAIR"
em5paydevce6="R5 EM4F SP PAID FOR SCOOTER"
em5paydevce7="R5 EM4G SP PAID FOR GRABBER"
em5paydevce8="R5 EM4H SP PD SPECIAL DRESS ITM"
em5paydevce9="R5 EM4I SP PAID ADAPTED UTENSILS"
em5payaltgth="R5 EM5 PAY FOR THESE ALTOGETHER"
em5morls1000="R5 EM6 MORE LESS OR ABOUT $1000"
em5morls100="R5 EM7 MORE LESS OR ABOUT $100"
cm5knowwell="R5 CM1 PEOPL KNOW EACH OTHR WELL"
cm5willnghlp="R5 CM2 PEOPL WILLG HLP EACH OTHR"
cm5peoptrstd="R5 CM4 PEOPLE CAN BE TRUSTED"
te5cellphone="R5 TE1 WORKING CELL PHONE"
te5othrphone="R5 TE3 ONE PHONE OTHER THAN CELL"
te5computer="R5 TE6 HAS A WORKING COMPUTER"
te5compoth="R5 TE8 USED COMPUTER ANYWHRE ELS"
te5tablet="R5 TE8A SP HAS A TABLET COMPUTER"
te5emailtext="R5 TE9 EMAIL OR TEXTING"
te5oftnemail="R5 TE10 EMAIL OR TEXTING OFTEN"
te5online="R5 TE11 ONLINE COMPUTER USE"
te5shoponli1="R5 TE12A INTERNET SHOP GROCERY"
te5shoponli2="R5 TE12B INTERNET BANKING"
te5shoponli3="R5 TE12C INTERNET ORDR REFLL RX "
te5socialnet="R5 TE12D SOCIAL NETWORK SITES"
te5intrntmd1="R5 TE13A INTERNET MEDICAL PROVDR"
te5intrntmd2="R5 TE13B INTERNET INSURANCE INFO"
te5intrntmd3="R5 TE13C INTERNET HEALTH CONDS"
md5canewlker="R5 MD1 USED CANE WALKER WHLCHAIR"
md5cane="R5 MD2 USED A CANE"
md5walker="R5 MD3 USED A WALKER"
md5wheelchar="R5 MD4 USED A WHEELCHAIR"
md5whelcrspc="R5 MD4A WHELCHAIR IN LIVNG SPACE"
md5scooter="R5 MD5 USE A SCOOTER"
md5scterinsp="R5 MD5A SCOOTER IN LIVING SPACE"
fl5cane="R5 F MD SP USES CANE"
fl5walker="R5 F MD SP USES WALKER"
fl5wheelchr="R5 F MD SP USES WHEELCHAIR"
fl5whlchrhom="R5 F MD SP HAS WHEELCHR AT HOME"
fl5scooter="R5 F MD SP USES SCOOTER"
fl5scooterhm="R5 F MD SP HAS SCOOTER AT HOME"
ss5heringaid="R5 SS3 HEARING AID USED"
ss5hearphone="R5 SS4A SP CAN USE TELEPHONE"
ss5convwradi="R5 SS4B CONVERSATIN WTH TV RADIO"
ss5convquiet="R5 SS4C CONVERS IN QUIET ROOM"
ss5glasseswr="R5 SS7 WEARS GLASSES CONTCTS"
ss5seewellst="R5 SS8A SEES ACROSS THE STREET"
ss5seestvgls="R5 SS8B TV ACROSS ROOM W GLASSES"
ss5glasscls="R5 SS10 WEAR GLS CONTCS SEE CLOS"
ss5othvisaid="R5 SS11 USED OTHER VISION AIDS"
ss5glrednewp="R5 SS12 CAN READ NEWSPAPER PRINT"
ss5probchswl="R5 SS13 PROBLEMS CHEW OR SWALLOW"
ss5probspeak="R5 SS14 PROBLEMS SPEAKING"
ss5painbothr="R5 SS15 BOTHERED BY PAIN"
ss5painlimts="R5 SS17 PAIN EVER LIMTS ACTIVIT"
ss5painmedof="R5 SS18A LST MNTH OFTEN PAIN MED"
ss5painwhe1="R5 SS18B BACK PAIN IN LAST MNTH"
ss5painwhe2="R5 SS18B HIP PAIN IN LAST MONTH"
ss5painwhe3="R5 SS18B KNEE PAIN IN LAST MNTH"
ss5painwhe4="R5 SS18B FOOT PAIN IN LAST MNTH"
ss5painwhe5="R5 SS18B HAND PAIN IN LAST MNTH"
ss5painwhe6="R5 SS18B WRIST PAIN IN LAST MNTH"
ss5painwhe7="R5 SS18B SHOULDR PAIN LST MNTH"
ss5painwhe8="R5 SS18B HEAD PAIN IN LAST MNTH"
ss5painwhe9="R5 SS18B NECK PAIN IN LAST MNTH"
ss5painwhe10="R5 SS18B ARM PAIN IN LAST MNTH"
ss5painwhe11="R5 SS18B LEG PAIN IN LAST MNTH"
ss5painwhe12="R5 SS18B STOMACH PAIN LAST MNTH"
ss5painwhe13="R5 SS18B OTHR SPCFY PAIN LST MO"
ss5probbreat="R5 SS19 BREATHING PROBLEMS"
ss5prbbrlimt="R5 SS20 BREATH PROBLS LIMT ACTIV"
ss5strnglmup="R5 SS21 UPPER BOD STRENGTH LIMIT"
ss5uplimtact="R5 SS22 UP BOD STRNGTH LIMT ACT"
ss5lwrbodstr="R5 SS23 LOWER BODY STRNGTH LIMIT"
ss5lwrbodimp="R5 SS24 LWER BOD STRNGTH IMT ACT"
ss5lowenergy="R5 SS25 LOW ENERGY IN LAST MONTH"
ss5loenlmtat="R5 SS26 LOW ENERGY EVER LIM ACT"
ss5prbbalcrd="R5 SS27 BALANCE OR COORD PROBS"
ss5prbbalcnt="R5 SS28 BAL COORD PROB LIMIT ACT"
fl5deaf="R5 F SS DEAF CURRENT ROUND "
fl5blind="R5 F SS BLIND CURRENT ROUND "
pc5walk6blks="R5 PC1 ABLE TO WALK 6 BLOCKS"
pc5walk3blks="R5 PC2 ABLE TO WALK 3 BLOCKS"
pc5up20stair="R5 PC3 ABLE TO WALK UP 20 STAIRS"
pc5up10stair="R5 PC4 ABLE TO WALK UP 10 STAIRS"
pc5car20pnds="R5 PC5 ABLE TO CARRY 20 POUNDS"
pc5car10pnds="R5 PC6 ABLE TO CARRY 10 POUNDS"
pc5geonknees="R5 PC7 ABLE TO GET DOWN ON KNEES"
pc5bendover="R5 PC8 ABLE TO BEND OVER"
pc5hvobovrhd="R5 PC9 HEAVY OBJECT ABOVE HEAD"
pc5rechovrhd="R5 PC10 ABLE TO REACH OVERHEAD"
pc5opnjarwhd="R5 PC11 OPEN SEALED JAR W HANDS"
pc5grspsmobj="R5 PC12 ABLE GRASP SMALL OBJECTS"
cp5memrygood="R5 CP1 HOW GOOD MEMRY AT PRESNT"
cp5knownspyr="R5 CP2 KNOWN SP 4 AT LEAST A YR"
cp5chgthink1="R5 CP3A SP DIFF REMEMBER DATE"
cp5chgthink2="R5 CP3B SP REPEATS SELF"
cp5chgthink3="R5 CP3C SP DIFF REMEMBER APPT"
cp5chgthink4="R5 CP3D SP CHNG INTRST ACT HOB"
cp5chgthink5="R5 CP3E SP DIFF WITH MONEY MGMT"
cp5chgthink6="R5 CP3F SP DIFF LEARNG USE TOOL"
cp5chgthink7="R5 CP3G SP PRBLMS WITH JDGMNT"
cp5chgthink8="R5 CP3H SP DLY PRBLMS W THNK MEM"
cp5memcogpr1="R5 CP4A LOST IN FAMILIAR ENVIRON"
cp5memcogpr2="R5 CP4B SP WANDERD OFF NO RETRN"
cp5memcogpr3="R5 CP4C SP ABLE LEFT ALONE 1 HR"
cp5memcogpr4="R5 CP4D SP HEARS SEES THNGS"
cp5dad8dem="R5 D DEMENTIA REPORTED IN PRIOR AD8"
cg5speaktosp="R5 CG1A MAY SPEAK TO SP ASK QUES"
cg5quesremem="R5 CG1C START W QUES ABOUT MEMRY"
cg5reascano1="R5 CG1D SP CANT ANS DEMENTIA"
cg5reascano2="R5 CG1D SP CANT ANS UNABLE SPEAK"
cg5reascano3="R5 CG1D SP CANT ANS UNABLE HEAR"
cg5reascano4="R5 CG1D SP CANT ANS SP REFUSED"
cg5reascano5="R5 CG1D SP CANT ANS PROXY REFUSD"
cg5reascano6="R5 CG1D SP CANT ANS NOT PRESENT"
cg5reascano7="R5 CG1D SP CANT ANS SP TOO ILL"
cg5reascano8="R5 CG1D SP CANT ANS LANG BARRIER"
cg5reascano9="R5 CG1D SP CANT ANS OTHR SPECIFY"
cg5ratememry="R5 CG2 RATE YOUR MEMORY"
cg5ofmemprob="R5 CG3 OFTN MEMRY PROBS INTERFER"
cg5memcom1yr="R5 CG4 MEMRY COMPARD TO 1 YR AGO"
cg5todaydat1="R5 CG6Aa TODAY'S DATE CORRCT MNTH"
cg5todaydat2="R5 CG6Ab TODAY'S DATE CORRECT DAY"
cg5todaydat3="R5 CG6Ac TODAY'S DATE CORRECT YR"
cg5todaydat5="R5 CG6Ad USED AID FOR MTH DAY YEAR"
cg5todaydat4="R5 CG6Ba TODAY'S DATE CORRCT DOW"
cg5todaydat6="R5 CG6Bb USED AID FOR DAY OF WEEK"
cg5prewrdrcl="R5 CG7PRE INTRO TO WORD RECALL"
cg5dwrdlstnm="R5 D WHICH WORD LIST ASSIGNED"
cg5wrdsrcal1="R5 CG8 1 TELL WORDS U CAN RECALL"
cg5wrdsrcal2="R5 CG8 2 TELL WORDS U CAN RECALL"
cg5wrdsrcal3="R5 CG8 3 TELL WORDS U CAN RECALL"
cg5wrdsrcal4="R5 CG8 4 TELL WORDS U CAN RECALL"
cg5wrdsrcal5="R5 CG8 5 TELL WORDS U CAN RECALL"
cg5wrdsrcal6="R5 CG8 6 TELL WORDS U CAN RECALL"
cg5wrdsrcal7="R5 CG8 7 TELL WORDS U CAN RECALL"
cg5wrdsrcal8="R5 CG8 8 TELL WORDS U CAN RECALL"
cg5wrdsrcal9="R5 CG8 9 TELL WORDS U CAN RECALL"
cg5wrdsrcal10="R5 CG8 10 TELLWORDS U CAN RECALL"
cg5dwrdimmrc="R5 D SCORE IMMEDIATE WORD RECALL"
cg5dwrdinone="R5 D IMMEDIATE RECALL NONE"
cg5dwrdirref="R5 D IMMEDIATE RECALL REFUSED"
cg5wrdsntlst="R5 CG8A WORDS NOT ON LIST"
cg5numnotlst="R5 CG8B NUM WORDS NOT ON LIST"
cg5probreca1="R5 CG9 SP HAD DIFF HEARING WORDS"
cg5probreca2="R5 CG9 INTERRUPTION AS LIST READ"
cg5probreca3="R5 CG9 PROB WORD RECALL SPECIFY"
cg5probreca4="R5 CG9 WD RECALL NO PROB OCCURRD"
cg5probreca5="R5 CG9 SP REFUSED WORD RECALL"
cg5dclkdraw="R5 D SCORE OF CLOCK DRAWING TEST"
cg5dclkimgcl="R5 D IMAGE CLARITY CLOCK DRAWING"
cg5atdrwclck="R5 CG10A SP ATTEMPT CLOCK DRAWIG"
cg5presidna1="R5 CG13A PRES LAST NAME CORRECT"
cg5presidna2="R5 CG13B PRES LAST NAME INCORRCT"
cg5presidna3="R5 CG13C PRES FIRST NAME CORRCT"
cg5presidna4="R5 CG13D PRES FIRST NAME INCORR"
cg5vpname1="R5 CG14A VP LAST NAME CORRECT"
cg5vpname2="R5 CG14B VP LAST NAME INCORRECT"
cg5vpname3="R5 CG14C VP FIRST NAME CORRECT"
cg5vpname4="R5 CG14D VP FIRST NAME INCORRECT"
cg5wrdsdcal1="R5 CG15 1 DELAYED WORD RECALL"
cg5wrdsdcal2="R5 CG15 2 DELAYED WORD RECALL"
cg5wrdsdcal3="R5 CG15 3 DELAYED WORD RECALL"
cg5wrdsdcal4="R5 CG15 4 DELAYED WORD RECALL"
cg5wrdsdcal5="R5 CG15 5 DELAYED WORD RECALL"
cg5wrdsdcal6="R5 CG15 6 DELAYED WORD RECALL"
cg5wrdsdcal7="R5 CG15 7 DELAYED WORD RECALL"
cg5wrdsdcal8="R5 CG15 8 DELAYED WORD RECALL"
cg5wrdsdcal9="R5 CG15 9 DELAYED WORD RECALL"
cg5wrdsdca10="R5 CG15 10 DELAYED WORD RECALL"
cg5dwrddlyrc="R5 D SCORE DELAYED WORD RECALL"
cg5dwrddnone="R5 D DELAYED RECALL NONE"
cg5dwrddrref="R5 D DELAYED RECALL REFUSED"
cg5wrdnotlst="R5 CG16 WORDS NOT ON LIST"
cg5numwrdnot="R5 CG17 NUM OF WORDS NOT ON LIST"
cg5dwrd1rcl="R5 D WORD1 IMMEDIATE RECALL"
cg5dwrd2rcl="R5 D WORD2 IMMEDIATE RECALL"
cg5dwrd3rcl="R5 D WORD3 IMMEDIATE RECALL"
cg5dwrd4rcl="R5 D WORD4 IMMEDIATE RECALL"
cg5dwrd5rcl="R5 D WORD5 IMMEDIATE RECALL"
cg5dwrd6rcl="R5 D WORD6 IMMEDIATE RECALL"
cg5dwrd7rcl="R5 D WORD7 IMMEDIATE RECALL"
cg5dwrd8rcl="R5 D WORD8 IMMEDIATE RECALL"
cg5dwrd9rcl="R5 D WORD9 IMMEDIATE RECALL"
cg5dwrd10rcl="R5 D WORD10 IMMEDIATE RECALL"
cg5dwrd1dly="R5 D WORD1 DELAYED RECALL"
cg5dwrd2dly="R5 D WORD2 DELAYED RECALL"
cg5dwrd3dly="R5 D WORD3 DELAYED RECALL"
cg5dwrd4dly="R5 D WORD4 DELAYED RECALL"
cg5dwrd5dly="R5 D WORD5 DELAYED RECALL"
cg5dwrd6dly="R5 D WORD6 DELAYED RECALL"
cg5dwrd7dly="R5 D WORD7 DELAYED RECALL"
cg5dwrd8dly="R5 D WORD8 DELAYED RECALL"
cg5dwrd9dly="R5 D WORD9 DELAYED RECALL"
cg5dwrd10dly="R5 D WORD10 DELAYED RECALL"
mo5outoft="R5 MO1 OFTEN GO OUTSIDE"
mo5outcane="R5 MO2 CANE USED OUTSIDE"
mo5outwalkr="R5 MO3 WALKER USED OUTSIDE"
mo5outwlchr="R5 MO4 WHEELCHAIR USED OUTSIDE"
mo5outsctr="R5 MO5 SCOOTER USED OUTSIDE"
mo5outhlp="R5 MO6 HELP GO OUTSIDE"
mo5outslf="R5 MO7 LEFT BY YOURSELF"
mo5outdif="R5 MO8 HOW DIFFICULT"
mo5outyrgo="R5 MO9 HOW OFTEN LEAVE"
mo5outwout="R5 MO10 STAYED IN NO HELP"
mo5oftgoarea="R5 MO11 HOW OFTEN GO OTHER AREAS"
mo5oflvslepr="R5 MO12 HOW OFTN LEAVE BEDROOM"
mo5insdcane="R5 MO13 OFTEN USED CANE INSIDE"
mo5insdwalkr="R5 MO14 OFTEN USED WALKER INSIDE"
mo5insdwlchr="R5 MO15 OFT USD WHEELCHAR INSIDE"
mo5insdsctr="R5 MO16 OFTEN USD SCOOTER INSIDE"
mo5oftholdwl="R5 MO17 OFTEN HOLD WALLS INSIDE"
mo5insdhlp="R5 MO18 GOT HELP INSIDE"
mo5insdslf="R5 MO20 HOW OFTEN BY YOURSELF"
mo5insddif="R5 MO21 HOW DIFF GET ARD W DEVCE"
mo5insdyrgo="R5 MO22 HOW OFTEN COMPRED YR AGO"
mo5insdwout="R5 MO23 PLACES INSIDE DID NOT GO"
mo5beddev="R5 MO24 OUT OF BED USED DEVICE"
mo5bedhlp="R5 MO25 GOT HELP OUT OF BED"
mo5bedslf="R5 MO26 OFT GOT OUT BED BY SLF"
mo5beddif="R5 MO27 DIFF GET OUT BED BY SELF"
mo5bedwout="R5 MO28 OFTEN HAD TO STAY IN BED"
mo5doutsfdf="R5 D GO OUTSIDE SELF "
mo5doutdevi="R5 D GO OUTSIDE USING DEVICES"
mo5douthelp="R5 D GO OUTSIDE USING HELP"
mo5dinsdsfdf="R5 D MOVE INSIDE SELF"
mo5dinsddevi="R5 D MOVE INSIDE WITH DEVICES"
mo5dinsdhelp="R5 D MOVE INSIDE WITH HELP"
mo5dbedsfdf="R5 D GET OUT OF BED"
mo5dbeddevi="R5 D DEVICE USE 2 GET OUT OF BED"
mo5dbedhelp="R5 D HELP TO GET OUT OF BED"
fl5didntleav="R5 F MO SP DID NOT LEAVE HOME"
fl5ntlvrmslp="R5 F MO SP DID NOT LEAVE BEDROOM"
dm5helpmobil="R5 DM1 GET HELP WITH MOBILITY"
dm5helpyrmor="R5 DM2 GETTING HELP YR OR MORE"
dm5yrsgethlp="R5 DM3A HOW MANY YRS GETTNG HELP"
dm5mthgethlp="R5 DM3B MNTH FIRST LAST GET HLP"
dm5yrgethlp="R5 DM3B YEAR FIRST LAST GET HLP"
dm5helpstmo="R5 DM3C MONTH MOBIL HELP STARTED"
dm5helpstyr="R5 DM3C1 YEAR MOBIL HELP STARTED"
dm5helpendmo="R5 DM3D MONTH MOBIL HELP ENDED"
dm5helpendyr="R5 DM3D1 YEAR MOBIL HELP ENDED"
dm5nohelp="R5 DM3E NO MOBIl HELP MTH PLUS"
dm5nohelpmos="R5 DM3F MONTHS OF NO MOBIl HELP"
dm5lstyrcane="R5 DM4 IN LST YR USE CANE WALKER"
dm5caneforyr="R5 DM5 USD CANE, ETC. YR OR MORE"
dm5yrsuscane="R5 DM6A YEARS USING A CANE, ETC"
dm5mtfrtcane="R5 DM6B MTH FST LST USE CANE ETC"
dm5yrfrtcane="R5 DM6B1 YR FST LST  USE CANE ETC"
dm5devstmo="R5 DM6C MONTH DEVICE USE STARTED"
dm5devstyr="R5 DM6C1 YEAR DEVICE USE STARTED"
dm5devendmo="R5 DM6D MONTH DEVICE USE ENDED"
dm5devendyr="R5 DM6D1 YEAR DEVICE USE ENDED"
dm5nodev="R5 DM6E NO DEVICE MONTH PLUS"
dm5nodevmos="R5 DM6F MONTHS OF NO DEVICE"
dm5mobhelp65="R5 DM7 GETTIG HLP W MOBIL AGE 65"
dm5snc65mohl="R5 DM8 SINCE 65 EV GET HLP W MOB"
dm5at65uscan="R5 DM9 USE CANE, ETC WHEN TRN 65"
dm5snc65uscn="R5 DM10 SINCE TURNED 65 USD CANE"
dm5dhlpyr="R5 D ANY MOBILITY HELP LAST YEAR/INT"
dm5dhlpst="R5 D MTHS MOBILITY HELP STARTED"
dm5dhlpend="R5 D MONTHS MOBILITY HELP ENDED"
dm5dhlpyrs="R5 D YEARS OF MOBILITY HELP"
dm5ddeviyr="R5 D MOB DEVICE USE LAST YR/INT"
dm5ddevist="R5 D MTHS DEVICE USE SINCE START"
dm5ddeviend="R5 D MONTHS DEVICE USE SINCE END"
dm5ddeviyrs="R5 D YEARS OF DEVICE USE"
dm5dmohlp="R5 D MONTHS OF MOBILITY HELP"
dm5dmodev="R5 D MONTHS OF MOBILITY DEVICE HELP"
dm5dmohlpgr="R5 D MOBILITY HELP GROUP"
dm5dmodevgr="R5 D MOBILITY DEVICE GROUP"
dmds5dintvl="R5 D MONTHS BETWEEN LAST INT AND EITHER CURRENT INT OR DATE OF DEATH"
dm5flag="R5 D SPECIAL CASES DM SECTION ROUTE"
dt5driveyr="R5 DT1A DRIVE IN LAST YEAR"
dt5oftedrive="R5 DT1 HOW OFTEN DRIVE PLACES"
dt5lastdrove="R5 DT2 WHEN LAST TIME YOU DROVE"
dt5mthltdrov="R5 DT2A1 MONTH LAST DROVE"
dt5yrlstdrov="R5 DT2A2 YEAR LAST DROVE"
dt5mthagodrv="R5 DT2B MONTHS AGO LAST DROVE"
dt5yragoldrv="R5 DT2C HOW MNY YRS AGO LST DROV"
dt5ageltdrov="R5 DT2D AGE WHEN LAST DROVE"
dt5avoidriv1="R5 DT3A AVOID DRIVING AT NIGHT"
dt5avoidriv2="R5 DT3A AVOID DRIVING ALONE"
dt5avoidriv3="R5 DT3A AVOID DRIVING HIGHWAYS"
dt5avoidriv4="R5 DT3A AVOID DRIVING BAD WEATHER"
dt5getoplcs1="R5 DT4A SP WALKED GOT PLACES"
dt5getoplcs2="R5 DT4B GOT RIDE FAM FRIEND PD"
dt5getoplcs3="R5 DT4C VANSHUTTLE PROV BY PLACE"
dt5getoplcs4="R5 DT4D VAN SHUTTLE FOR SENIORS"
dt5getoplcs5="R5 DT4E SP TOOK PUBLIC TRANSPRT"
dt5getoplcs6="R5 DT4F SP TOOK TAXI GOT PLACES"
dt5getoplcs7="R5 DT4G GOT PLACES OTHR SPECIFY"
dt5otfrfamtk="R5 DT6 ANTH FND FAM MEM TOOK YOU"
fl5drives="R5 F DT SP DRIVES CAR"
fl5drvlstyr="R5 F DT SP DROVE CAR IN PAST YR"
fl5dneverdrv="R5 F DT SP NEVER DROVE WHEN ADDED"
ha5laun="R5 HA1 HOW LAUNDRY GOT DONE"
ha5launslf="R5 HA1A DO LAUNDRY YOURSELF"
ha5whrmachi1="R5 HA2 WASH MACHINE IN HOME"
ha5whrmachi2="R5 HA2 WASH MACHIN IN BUILDING"
ha5whrmachi3="R5 HA2 WASH MACHIN LAUNDROMAT"
ha5whrmachi4="R5 HA2 WASH MACHIN SINK IN HOME"
ha5whrmachi5="R5 HA2 WASH MACH SINK IN BUILDNG"
ha5whrmachi6="R5 HA2 WASH MACHIN OTHR SPECIFY"
ha5dlaunreas="R5 D LAUNDRY REASN WITH BY OTHERS"
ha5laundif="R5 HA5 DIFF DOING LAUNDY BY SELF"
ha5launoft="R5 HA6 HOW OFTEN DO LAUNDRY"
ha5launwout="R5 HA7 EVER GO WOUT CLEAN LAUNDR"
ha5shop="R5 HA20 HOW YOUR SHOPPING DONE"
ha5shopslf="R5 HA20A EVER SHOP BY YOURSELF"
ha5howpaygr1="R5 HA22 PAY GROC PERS ITMS CASH"
ha5howpaygr2="R5 HA22 PAY GROC PERS ITMS CHCK"
ha5howpaygr3="R5 HA22 PAY GROC PERS ITMS DEBIT"
ha5howpaygr4="R5 HA22 PAY GROC PERS CREDIT"
ha5howpaygr5="R5 HA22 PAY GROC PERS FOOD STMP"
ha5howpaygr6="R5 HA22 PAY GROC PERS SMON ELS"
ha5howpaygr7="R5 HA22 PAY GROC PERS OTHR SPEC"
ha5howgtstr1="R5 HA23 DROVE TO THE STORE"
ha5howgtstr2="R5 HA23 FAM FRND PD HLP DROVE"
ha5howgtstr3="R5 HA23 VAN PLACE SP LIVES DROVE"
ha5howgtstr4="R5 HA23 VAN 4 DIS SENIORS DROVE"
ha5howgtstr5="R5 HA23 PUBLIC TRANSPORT 2 STORE"
ha5howgtstr6="R5 HA23 SP TOOK TAXI 2 THE STORE"
ha5howgtstr7="R5 HA23 SP WALKED TO THE STORE"
ha5howgtstr8="R5 HA23 OTHR SPECIFY TO STORE"
ha5shopcart="R5 HA24A EVER USE MOTORIZED CART"
ha5shoplean="R5 HA24B EVER LEAN ON SHOP CART"
ha5dshopreas="R5 D SHOP REASN WITH BY OTHERS "
ha5shopdif="R5 HA27 DIFF SHOPPING BY SELF"
ha5shopoft="R5 HA28 HOW OFT SHOP GROCERIES"
ha5shopwout="R5 HA29 EVER GO WITHOUT GROCRIES"
ha5meal="R5 HA30 HOW HOT MEALS GET MADE"
ha5mealslf="R5 HA30A MAKE HOT MEALS YOURSELF"
ha5restamels="R5 HA30B OFTN HAV RESTARNT MEALS"
ha5mealwheel="R5 HA30C OFTN GET MEALS ON WHEEL"
ha5oftmicrow="R5 HA31 OFTEN USE THE MICROWAVE"
ha5dmealreas="R5 D MEALS REASN WITH BY OTHERS"
ha5mealdif="R5 HA34 DIFICULTY MAK MEALS SELF"
ha5mealoft="R5 HA35 HOW OFTEN MAKE HOT MEALS"
ha5mealwout="R5 HA36 EVER GO WITHOUT HOT MEAL"
ha5bank="R5 HA40 HOW BILLS BANKIN HANDLED"
ha5bankslf="R5 HA40A HNDL BILLS BNKING YRSLF"
ha5dbankreas="R5 D BANK BILL REASN WITH BY OTH"
ha5bankdif="R5 HA44 DIF HNDL BLLS BNKING SLF"
ha5bankoft="R5 HA45 HOW OFTEN YOU PAY BILLS"
ha5bankwout="R5 HA46 EVER GO WOUT PAYIN BILLS"
ha5money="R5 HA50 MONEY MATTERS TO HANDLE"
ha5moneyhlp="R5 HA51 ANYONE HLP W MONY MATTRS"
ha5dlaunsfdf="R5 D LAUNDRY SELF AND DIFF LEVEL"
ha5dshopsfdf="R5 D SLF SHOPPING AND DIFF LEVEL"
ha5dmealsfdf="R5 D SELF MEALS AND DIFF LEVEL"
ha5dbanksfdf="R5 D SELF BANKS AND DIFF LEVEL"
ha5dmealwhl="R5 D HELPER IS MEALS ON WHEELS"
ha5dmealtkot="R5 D HELPER IS RESTAURNT TAKEOUT"
sc5eatdev="R5 SC1 EVER USE ADAPTED UTENSILS"
sc5eatdevoft="R5 SC2 OFTEN USE ADAPTED UTENSLS"
sc5eathlp="R5 SC3 DID ANYONE HELP YOU EAT"
sc5eatslfoft="R5 SC4 HOW OFTEN EAT BY YOURSELF"
sc5eatslfdif="R5 SC5 DIFFICULTY EATING BY SELF"
sc5eatwout="R5 SC6 GO WOUT EAT BECSE NO HELP"
sc5showrbat1="R5 SC7 SP SHOWERED"
sc5showrbat2="R5 SC7 SP TOOK BATHS IN A TUB"
sc5showrbat3="R5 SC7 SP WASHED SOME OTHR WAY"
sc5bdevdec="R5 SC7A USE BATH DEVICE IN LML"
sc5prfrshbth="R5 SC8 PREFER SHOWR BATH OR OTHR"
sc5scusgrbrs="R5 SC9 HOW OFTEN USE GRAB BARS"
sc5shtubseat="R5 SC10 OFTN USE SHOWR TUB SEAT"
sc5bathhlp="R5 SC11 ANYN HLP SHOWR BATH OTHR"
sc5bathoft="R5 SC12 HOW OFTEN BATHE YOURSELF"
sc5bathdif="R5 SC13 DIFF USING BARS OR SEATS"
sc5bathyrgo="R5 SC14 BATHE MRE OFT THN YR AGO"
sc5bathwout="R5 SC15 EVER GO WITHOUT WASHING"
sc5usvartoi1="R5 SC16 SP USED PORTABLE COMMODE"
sc5usvartoi2="R5 SC16 SP USED PADS UNDERGMT"
sc5usvartoi3="R5 SC16 USED GRABBARS FR TOILET"
sc5usvartoi4="R5 SC16 USED RAISED TOILET SEAT"
sc5toilhlp="R5 SC17 ANYON HLP YOU USE TOILET"
sc5toiloft="R5 SC18 OFTEN USE TOILET BY SELF"
sc5toildif="R5 SC19 DIFFICUTY TOILETING SELF"
sc5toilwout="R5 SC20 ACCIDENT WET SOIL CLTHES"
sc5dresoft="R5 SC21 OFTEN YOU GET DRESSED"
sc5dresdev="R5 SC22 USE SPECL ITEMS TO DRESS"
sc5dreshlp="R5 SC23 ANYONE HELP GET DRESSED"
sc5dresslf="R5 SC24 OFTEN YOU DRESS YOURSELF"
sc5dresdif="R5 SC25 DIF WHN US SP ITMS YRSLF"
sc5dresyrgo="R5 SC26 HOW OFTN YOU GET DRESSED"
sc5dreswout="R5 SC27 GO WITHOUT GTTNG DRESSED"
sc5deatdevi="R5 D USES DEVICES WHILE EATING"
sc5deathelp="R5 D HAS HELP EATING"
sc5deatsfdf="R5 D DIFF EATING BY SELF WO HELP"
sc5dbathdevi="R5 D USES DEVICES WHILE BATHING"
sc5dbathhelp="R5 D HAS HELP WHILE BATHING"
sc5dbathsfdf="R5 D DIFF BATHING SELF NO HELP"
sc5dtoildevi="R5 D USES DEVICE WHILE TOILETING"
sc5dtoilhelp="R5 D HAS HELP WHILE TOILETING"
sc5dtoilsfdf="R5 D DIFF LEVEL TOILETING SELF"
sc5ddresdevi="R5 D USES DEVICES WHILE DRESSING"
sc5ddreshelp="R5 D HAS HELP WHILE DRESSING"
sc5ddressfdf="R5 D DIFF LEVEL DRESSING SELF"
fl5showering="R5 F SC SP USES SHOWER"
fl5takingbth="R5 F SC SP TAKES BATHS"
fl5washingup="R5 F SC SP WASHES OTHER WAY"
ds5gethlpeat="R5 DS1 GET HELP WITH EATING, ETC"
ds5hlpmrtnyr="R5 DS2 GET HELP FOR YEAR OR MORE"
ds5yrsgethlp="R5 DS3A HOW MANY YRS GETTING HLP"
ds5mthgethlp="R5 DS3B MNTH FIRST/LAST GET HELP"
ds5yrmthgethlp="R5 DS3B1 YEAR FIRST/LAST GET HELP"
ds5helpstmo="R5 DS3C MONTH SELF CARE HLP START"
ds5helpstyr="R5 DS3C1 YEAR SELF CARE HELP STARTED"
ds5helpendmo="R5 DS3D MONTH SELF CARE HELP ENDED"
ds5helpendyr="R5 DS3D1 YEAR SELF CARE HELP ENDED"
ds5nohelp="R5 DS3E NO SELF CARE HELP MTH PLUS"
ds5nohelpmos="R5 DS3F MONTHS OF NO SELF CARE HELP"
ds5gthptrn65="R5 DS4 GET HLP ARND TIME TRND 65"
ds5gthpsin65="R5 DS5 GETTING HLP SNCE TRNED 65"
ds5dhlpyr="R5 D ANY SELF CARE HELP LAST YEAR/INT"
ds5dhlpst="R5 D MTHS SINCE SLF CARE HELP ST"
ds5dhlpend="R5 D MTHS SINCE SLF CARE HLP END"
ds5dhlpyrs="R5 D YEARS HELP IN CARING 4 SELF"
ds5dschlp="R5 D MONTHS OF SELF CARE HELP"
ds5dschlpgr="R5 D SELF CARE HELP GROUP"
ds5flag="R5 D SPECIAL CASES DS SECTION ROUTE"
mc5meds="R5 MC1 IN MNTH TKE MEDS PRESCRBD"
mc5medstrk="R5 MC2 KEEP TRCK PRESCRIED MEDS"
mc5medsslf="R5 MC2A LAST MNTH KEEP TRACK SLF"
mc5whrgtmed1="R5 MC3 SP GOT MEDS LOCAL STORE"
mc5whrgtmed2="R5 MC3 SP GOT MEDS BY MAIL"
mc5whrgtmed3="R5 MC3 SP GOT MEDS HC PRVDR HSP"
mc5whrgtmed4="R5 MC3 SP GOT MEDS OTHR SPECIFY"
mc5howpkupm1="R5 MC3B SP PICKD UP MEDS BY SELF"
mc5howpkupm2="R5 MC3B SP HAD MEDS DELIVERED"
mc5howpkupm3="R5 MC3B SMEON ELSE PICKD UP MEDS"
mc5medsrem="R5 MC4 USE REMNDERS TO KEEP TRCK"
mc5dmedsreas="R5 D MEDS REASN BY WITH OTHERS "
mc5medsdif="R5 MC7 HOW DIFFIC KEEP TRACK MED"
mc5medsyrgo="R5 MC8 COMPAR YR AGO HW KEP TRCK"
mc5medsmis="R5 MC9 MAKE MISTAKE TAKING MEDS"
mc5havregdoc="R5 MC10 YOU HAVE REGULAR DOCTOR"
mc5regdoclyr="R5 MC12 SEEN REG DOC WTHN LST YR"
mc5hwgtregd1="R5 MC15 SP DROVE SELF TO REG DOC"
mc5hwgtregd2="R5 MC15 FAM PD HLP DRVE REG DOC"
mc5hwgtregd3="R5 MC15 VAN PLCE SP LIVE REG DOC"
mc5hwgtregd4="R5 MC15 VAN FR DIS SENIOR REG DC"
mc5hwgtregd5="R5 MC15 PUBLIC TRANSPORT REG DOC"
mc5hwgtregd6="R5 MC15 SP TOOK TAXI TO REG DOC"
mc5hwgtregd7="R5 MC15 SP WALKED TO REG DOC"
mc5hwgtregd8="R5 MC15 REG DOC WAS HOME VISIT"
mc5hwgtregd9="R5 MC15 OTHR SPECIFY REG DOC"
mc5ansitindr="R5 MC16 ANONE SIT IN W YOU AT DR"
mc5tpersevr1="R5 MC19 HLP UPTO EXAM TBL DRESS"
mc5tpersevr2="R5 MC19 REMND SP OF QSTNS FR DOC"
mc5tpersevr3="R5 MC19 ASK TELL DOC THINGS 4 SP"
mc5tpersevr4="R5 MC19 HLP SP UNDERSTAND DOC"
mc5chginspln="R5 MC20 CHGD ADD INS OR DRUG PLN"
mc5anhlpwdec="R5 MC21 ANYONE HELP W DECISION"
mc5dmedssfdf="R5 D DIFF LEVEL MEDICATIONS SELF"
pa5vistfrfam="R5 PA1 EVER VISIT FRIENDS FAMILY"
pa5hlkepfvst="R5 PA2 HLTH KP FR VIST FAM FRNDS"
pa5trkpfrvis="R5 PA3 TRAN PRB KP FR VST FRNDS"
pa5impvstfam="R5 PA4 IMPRTNT VISIT FRNDS FAMLY"
pa5attrelser="R5 PA5 EVER ATTEND RELIG SERVCES"
pa5htkfrrlsr="R5 PA6 HEALTH KEEP FRM RELI SERV"
pa5trprrelsr="R5 PA7 TRAN PRO KEEP FM RELG SER"
pa5imprelser="R5 PA8 HW IMPORT ARE RELIG SERVS"
pa5clbmtgrac="R5 PA9 CLUB MEETINGS GRP ACTIVES"
pa5hlkpfrclb="R5 PA10 HELTH KEP FRM CLB MTINGS"
pa5trprkpfgr="R5 PA11 TRANS PROB KEEP FM GROPS"
pa5imparclub="R5 PA12 IMPORT PARTIC CLUBS GRUP"
pa5outfrenjy="R5 PA13 EVER GO OUT FOR ENJOYMNT"
pa5hlkpgoenj="R5 PA14 HLTH KP GO OUT FOR ENJOY"
pa5trprgoout="R5 PA15 TRANSPROB KEEP FM GO OUT"
pa5impouteny="R5 PA16 IMPORT GO OUT FOR ENJOYT"
pa5workfrpay="R5 PA17 EVER WORK FOR PAY"
pa5hlkpfrwrk="R5 PA18 HEALTH KEEP YOU FRM WORK"
pa5voltrwork="R5 PA19 EVER DO VOLUNTEER WORK"
pa5hlkpfrvol="R5 PA20 HELTH KEEP FM VOLUNTRING"
pa5prcranoth="R5 PA21 PROVIDE CARE ANTHER PERS"
pa5evrgowalk="R5 PA23 EVER GO WALKING"
pa5vigoractv="R5 PA24 EVER VIGOROUS ACTIVITIES"
pa5dofavact="R5 PA25A GET TO DO FAV ACT LST YR"
pa5helmfvact="R5 PA26 HEALTH LIMIT FAV ACTIVTY MONTH"
pa5fvactlimyr="R5 PA26A HEALTH LIMIT FAV ACTIVITY YEAR"
pa5fvactstill="R5 PA27 STILL FAVORITE ACTIVITY"
pa5actnwlim="R5 PA28 HEALTH LIMIT NEW FAV ACTIVITY MONTH"
pa5actnwlimyr="R5 PA28A HEALTH LIMIT NEW FAV ACTIVITY YEAR"
pa5dfavact="R5 D FAVORITE ACTIVITY AT R5"
pa1dv2favact="R1 D VERSION 2 FAVORITE ACTIVITY"
rh5rehab="R5 RH1 RECEIVED REHAB IN LAST YEAR"
rh5rehabmo="R5 RH1A MONTHS OF REHAB"
rh5rehabweek="R5 RH1B WEEKS OF REHAB"
rh5rehabsurg="R5 RH2 REHAB POST SURGERY"
rh5surgcond="R5 RH3 MAIN MED CONDITION FOR SURGERY"
rh5rehabcond="R5 RH4 MAIN MED CONDITION FOR REHAB"
rh5funcback="R5 RH5 IMPROVE FUNCTION IN BACK"
rh5funchips="R5 RH5 IMPROVE FUNCTION IN HIPS"
rh5funcknees="R5 RH5 IMPROVE FUNCTION IN KNEES"
rh5funcfeet="R5 RH5 IMPROVE FUNCTION IN FEET"
rh5funchands="R5 RH5 IMPROVE FUNCTION IN HANDS"
rh5funcwrist="R5 RH5 IMPROVE FUNCTION IN WRIST"
rh5funcshold="R5 RH5 IMPROVE FUNCTION IN SHOULDERS"
rh5funchead="R5 RH5 IMPROVE FUNCTION IN HEAD"
rh5funcneck="R5 RH5 IMPROVE FUNCTION IN NECK"
rh5funcarms="R5 RH5 IMPROVE FUNCTION IN ARMS"
rh5funclegs="R5 RH5 IMPROVE FUNCTION IN LEGS"
rh5funcstom="R5 RH5 IMPROVE FUNCTION IN STOMACH"
rh5funcmouth="R5 RH5 IMPROVE FUNCTION IN MOUTH"
rh5funcheart="R5 RH5 IMPROVE FUNCTION IN HEART"
rh5funclung="R5 RH5 IMPROVE FUNCTION IN LUNGS"
rh5funcos="R5 RH5 IMPROVE FUNCTION OTHER SPECIFY"
rh5funcnotsp="R5 RH5 IMPROVE FUNCTION NO SPECIFIC PLACE"
rh5impchew="R5 RH6 IMPROVE CHEWING SWALLOWING"
rh5impspeak="R5 RH6 IMPROVE SPEAKING BEING UNDERSTOOD"
rh5impspain="R5 RH6 IMPROVE PAIN LEVEL"
rh5impbreath="R5 RH6 IMPROVE BREATHING"
rh5impweak="R5 RH6 IMPROVE STRENGTH"
rh5impmove="R5 RH6 IMPROVE MOVEMENT RANGE OF MOTION"
rh5impenergy="R5 RH6 IMPROVE ENERGY LEVEL"
rh5impbal="R5 RH6 IMPROVE BALANCE COORDINATION"
rh5impfall="R5 RH6 IMPROVE PROBLEMS WITH FALLS"
rh5impmemory="R5 RH6 IMPROVE MEMORY"
rh5impnone="R5 RH6 IMPROVE NONE OF THESE PROBLEMS"
rh5impbed="R5 RH6B IMPROVE GETTING OUT OF BED"
rh5impwalk="R5 RH6B IMPROVE WALKING INSIDE HOME"
rh5impleave="R5 RH6B IMPROVE LEAVING HOME OUTSIDE"
rh5impdistnc="R5 RH6B IMPROVE WALKING DISTANCES OUTSIDE"
rh5impclimb="R5 RH6B IMPROVE CLIMBING STAIRS"
rh5impdrive="R5 RH6B IMPROVE DRIVING"
rh5imptransp="R5 RH6B IMPROVE USING OTHER TRANSPORTATION"
rh5impnotths="R5 RH6B IMPROVE NONE OF THESE MOBIL ACT"
rh5impsc="R5 RH6C IMPROVE CARING FOR SELF"
rh5imphh="R5 RH6C IMPROVE HOUSEHOLD ACTIVITIES"
rh5impcomp="R5 RH6C IMPROVE USING COMPUTER TABLET"
rh5impwork="R5 RH6C IMPROVE WORKING VOLUNTEERING"
rh5impcare="R5 RH6C IMPROVE PROVIDING CARE"
rh5impactiv="R5 RH6C IMPROVE PARTICIPATING ACTIVITIES"
rh5impactnon="R5 RH6C IMPROVE NONE OF THESE ACTIVITIES"
rh5devcane="R5 RH6D THERAPIST RECOMMEND CANE WALKER"
rh5devwhlch="R5 RH6D THERAPIST RECOMMEND WHEELCHR SCOOTER"
rh5devramp="R5 RH6D THERAPIST RECOMMEND ENTRANCE RAMP"
rh5devstair="R5 RH6D THERAPIST RECOMMEND STAIR LIFT GLIDE"
rh5devtub="R5 RH6D THERAPIST RECOMMEND GRABBAR TUB SEAT"
rh5devtoil="R5 RH6D THERAPIST RECOMMEND GRABBAR TOIL SEAT"
rh5deveat="R5 RH6D THERAPIST RECOMMEND ADAPTED UTENSIL"
rh5devdres="R5 RH6D THERAPIST RECOMMEND DRESSING DEV"
rh5devgrab="R5 RH6D THERAPIST RECOMMEND REACHER GRABBER"
rh5devcomp="R5 RH6D THERAPIST RECOMMEND COMPUTER DEVICE"
rh5devcar="R5 RH6D THERAPIST RECOMMEND CAR DEVICE"
rh5devother="R5 RH6D THERAPIST RECOMMEND OTHER CHANGES"
rh5place1="R5 RH7A RECEIVE REHAB OVERNIGHT HOSP NH REHAB"
rh5place2="R5 RH7B RECEIVE REHAB OUTPATIENT"
rh5place3="R5 RH7C RECEIVE REHAB HOME"
rh5place4="R5 RH7D RECEIVE REHAB SOMEWHERE ELSE"
rh5place5="R5 RH7E RECEIVE REHAB OTHER SPECIFY PLACE TYPE"
rh5placelast="R5 RH8 PLACE LAST RECEIVED REHAB"
rh5ability="R5 RH9 FUNCTIONING IMPROVE IN REHAB"
rh5abilimp="R5 RH9A HOW MUCH FUNCTIONING IMPROVE IN REHAB"
rh5abilworse="R5 RH9B HOW MUCH FUNCTIONING WORSE IN REHAB"
rh5rehabnow="R5 RH10 STILL RECEIVING REHAB"
rh5metgoals="R5 RH11 MET GOALS WHEN REHAB ENDED"
rh5metinsur="R5 RH12 MET INSURANCE LIMIT WHEN REHAB ENDED"
rh5abilnow="R5 RH13 FUNCTIONING IMPROVE WHEN REHAB ENDED"
rh5nowimp="R5 RH14HOW MUCH FUNCTION IMPROVE AFTER REHAB"
rh5nowworse="R5 RH14HOW MUCH FUNCTION WORSE AFTER REHAB"
sd5smokedreg="R5 SD1 SMOKED REGULARLY"
sd5smokesnow="R5 SD2 SMOKES NOW"
sd5numcigday="R5 SD3 NUM OF CIGARETTES PER DAY"
sd5agesrtsmk="R5 SD4 AGE STARTED SMOKING"
sd5agelstsmk="R5 SD5 AGE LAST SMOKED REGULARLY"
pe5whhndsign="R5 PE1 HAND USE TO SIGN YOR NAME"
pe5surghdwrt="R5 PE2 HAVE SURGRY TO HAND WRIST"
pe5surgyside="R5 PE3 WHICH SIDE WAS SURGERY"
pe5flruppain="R5 PE4 EXPER FLARE UP PAIN HAND"
pe5sideflrup="R5 PE5 SIDE CURRNT FLARE UP PAIN"
pe5surgarmsh="R5 PE6 SURGERY ARM OR SHOULDER"
pe5sidsurgar="R5 PE7 SIDE SURGERY ARM OR SHLDR"
pe5surgyhips="R5 PE8 SURG HIPS INCLUD REPLCMNT"
pe5sidhipsrg="R5 PE9 SIDE WAS HIP SURGERY ON"
pe5stndwhold="R5 PE11 STAND WITHOUT HOLDING ON"
pe5upchbyslf="R5 PE12 GET UP OUT CHAIR BY SELF"
pe5wlkdsself="R5 PE13 WALK SHORT DIST BY SELF"
fl5lefthand="R5 F PE CAN SP DO LEFT HAND TEST"
fl5righthand="R5 F PE CAN SP DO RGT HAND TEST"
fl5eiherhand="R5 F PE CAN SP DO EITHR HAND TST"
fl5lftgrptst="R5 F PE CAN SP DO LFT GRIP TEST"
fl5rhtgrptst="R5 F PE CAN SP DO RIGHT GRIP TST"
fl5charstnds="R5 F PE CAN SP DO CHAIR STANDS"
fl5balstands="R5 F PE CAN SP DO BALANCE STANDS"
fl5wlkingrse="R5 F PE CAN SP DO WALKING COURSE"
ba5dblssadm="R5 D BALANCE SIDE BY SIDE ADMIN"
ba5dblstadm="R5 D BALANCE SEMI TANDEM ADMIN"
ba5dblftadm="R5 D BALANCE FULL TANDEM ADMIN"
ba5dblopadm="R5 D BALANCE 1 LEG OP EYE ADMIN"
ba5dblcladm="R5 D BALANCE 1 LEG CLS EYE ADMIN"
wa5dwlkadm="R5 D WALKING COURSE ADMIN"
ch5dschradm="R5 D SINGLE CHAIR ADMIN"
ch5drchradm="R5 D REPEAT CHAIR ADMIN"
gr5dgripadm="R5 D GRIP STRENGTH ADMIN"
wc5dwaistadm="R5 D WAIST CIRCUMFERENCE ADMIN"
pk5dpeakadm="R5 D PEAK AIR FLOW ADMIN"
ab5datemonth="R5 AB COVER DATE MONTH"
ab5dateyear="R5 AB COVER DATE YEAR"
in5strtabhrs="R5 IN8 START TIME HOURS"
in5strtabmin="R5 IN8 START TIME MINUTES"
in5strtmampm="R5 IN8 START TIME AM OR PM"
ba5sxsresult="R5 BA3 SIDE BY SIDE STAND RESULT"
ba5blstdsecs="R5 BA4A SECS SIDE BY SIDE STAND"
ba5blstdhndr="R5 BA4B HNRDS SIDE BY SIDE STND"
ba5rsn1ssstd="R5 BA5 1 NO STAND SP FELT UNSAFE"
ba5rsn2ssstd="R5 BA5 2 NO STAND PRXY FELT UNSF"
ba5rsn3ssstd="R5 BA5 3 NO STND INTWR FELT UNSF"
ba5rsn4ssstd="R5 BA5 4NO STND SP UNABL2UNDRSTD"
ba5rsn9ssstd="R5 BA5 9 NO STAND OTHER SPECIFY"
ba5stdmreslt="R5 BA7 SEMI TANDEM STAND RESULT"
ba5stdmsecs="R5 BA8A SECS HELD SEMI TANDM STD"
ba5stdmhndr="R5 BA8B HNRDS HLD SEMI TANDM STD"
ba5rsn1ststd="R5 BA9 1 NO STNDM SP FELT UNSAFE"
ba5rsn2ststd="R5 BA9 2NO STNDM PRXY FELT UNSAF"
ba5rsn3ststd="R5 BA9 3 NO STNDM INTR FELT UNSF"
ba5rsn4ststd="R5 BA9 4NO STNDM SP UNABL2UNDSTD"
ba5rsn9ststd="R5 BA9 9 NO STNDM OTHER SPECIFY"
ba5ftdmreslt="R5 BA11 FULL TANDEM STAND RESULT"
ba5ftdmsecs="R5 BA12A SECS HLD FULL TANDM STD"
ba5ftdmhndr="R5 BA12B HNRDS HLD FLL TANDM STD"
ba5rsn1ftstd="R5 BA13 1 NO FTNDM SP FLT UNSAFE"
ba5rsn2ftstd="R5 BA13 2NO FTNDM PRXY FLT UNSAF"
ba5rsn3ftstd="R5 BA13 3 NO FTNDM INTR FLT UNSF"
ba5rsn4ftstd="R5 BA13 4NO FTNDM SP UNABL2UNDST"
ba5rsn9ftstd="R5 BA13 9 NO FTNDM OTHER SPECIFY"
ba51leoreslt="R5 BA15 ONE LEG STAND EYES OPEN"
ba51leosfsec="R5 BA16A SECS HLD 1LEG EYES OPEN"
ba51leohndr="R5 BA16B HNRDS HLD 1LEG EYE OPEN"
ba5rsn11leo="R5 BA17 1 NO1LEGEO SP FLT UNSAFE"
ba5rsn21leo="R5 BA17 2NO1LEGEO PRXY FLT UNSAF"
ba5rsn31leo="R5 BA17 3 NO1LEGEO INTR FLT UNSF"
ba5rsn41leo="R5 BA17 4NO1LEGEO SP UNABL2UNDST"
ba5rsn91leo="R5 BA17 9NO1LEGEO OTHER SPECIFY"
ba51lecreslt="R5 BA19 ONE LEG STAND EYES CLOS"
ba51lecsfsec="R5 BA20A SECS HLD 1LEG EYES CLOS"
ba51lechndr="R5 BA20B HNRDS HLD 1LEG EYE CLOS"
ba5rsn11lec="R5 BA21 1 NO1LEGEC SP FLT UNSAFE"
ba5rsn21lec="R5 BA21 2NO1LEGEC PRXY FLT UNSAF"
ba5rsn31lec="R5 BA21 3 NO1LEGEC INTR FLT UNSF"
ba5rsn41lec="R5 BA21 4NO1LEGEC SP UNABL2UNDST"
ba5rsn91lec="R5 BA21 9NO1LEGEC OTHER SPECIFY"
wa5wlkcorspc="R5 WA2 WALKING COURSE SPACE"
wa5wkaidused="R5 WA4 WALKING AID USED COURSE 1"
wa5wlkc1rslt="R5 WA5 WALKING COURSE 1 RESULT"
wa5wlkc1secs="R5 WA6A SECS HLD WALKNG COURSE1"
wa5wlk1hndr="R5 WA6B HNRDS HLD WALKNG COURSE1"
wa5rsn11wkc="R5 WA7 1 WLKCOURS1 SP FLT UNSAFE"
wa5rsn21wkc="R5 WA7 2WLKCOURS1 PRXY FLT UNSAF"
wa5rsn31wkc="R5 WA7 3WLKCOURS1 INTR FLT UNSF"
wa5rsn41wkc="R5 WA7 4WLKCOURS1 SP UNABL2UNDST"
wa5rsn51wkc="R5 WA7 5WLKCOURS1 NOT APPR SPACE"
wa5rsn91wkc="R5 WA7 9WLKCOURS1 OTHER SPECIFY"
wa5wkaidusc2="R5 WA8 WALKING AID USED COURSE 2"
wa5wlkc2rslt="R5 WA9 WALKING COURSE 2 RESULT"
wa5wlkc2secs="R5 WA10A SECS HLD WALKNG COURSE2"
wa5wlk2hndr="R5 WA10B HNRDS HLD WALKNG COURS2"
wa5rsn12wkc="R5 WA11 1 WKCOURS2 SP FLT UNSAFE"
wa5rsn22wkc="R5 WA11 2WKCOURS2 PRXY FLT UNSAF"
wa5rsn32wkc="R5 WA11 3WKCOURS2 INTR FLT UNSF"
wa5rsn42wkc="R5 WA11 4WKCOURS2 SP UNABL2UNDST"
wa5rsn92wkc="R5 WA11 9WKCOURS2 OTHER SPECIFY"
ch5chravail="R5 CH2 APPROPRIATE CHAIR AVAIL"
ch5chstcompl="R5 CH4 CHAIR STND COMPLETED TRY1"
ch5chairheit="R5 CH5 CHAIR HEIGHT(INCHES)"
ch5whlchrusd="R5 CH6 WHEELCHAIR USED"
ch5sgchstres="R5 CH7 SINGLE CHAIR STAND RESLT"
ch5armuse="R5 CH8 CHAIR STAND ARM USE"
ch5rsn11chs="R5 CH9 1CH STAND1 SP FLT UNSAFE"
ch5rsn21chs="R5 CH9 2CH STAND1 PRXY FLT UNSAF"
ch5rsn31chs="R5 CH9 3CH STAND1 INTR FLT UNSF"
ch5rsn41chs="R5 CH9 4CH STAND1 SP UNABL2UNDST"
ch5rsn51chs="R5 CH9 5CH STAND1 NOT APPR CHAIR"
ch5rsn91chs="R5 CH9 9CH STAND1 OTHER SPECIFY"
ch52chstrslt="R5 CH12 REPEAT CHAIR STAND RSLTS"
ch5chstndsec="R5 CH13A TIME REPEAT CH STD SECS"
ch5chstdhndr="R5 CH13B TIME RPEAT CH STD HNRDS"
ch5chstddone="R5 CH14 NUMBER CHAIR STANDS DONE"
ch5chstntdn1="R5 CH15 1 CH STD SP TIRED"
ch5chstntdn2="R5 CH15 2 CH STD SP USED ARMS"
ch5chstntdn3="R5 CH15 3 CH STD OVER 1 MIN"
ch5chstntdn4="R5 CH15 4 CH STD CNCRN SP SAFETY"
ch5chstntdn5="R5 CH15 5 CH STD SP STOPPED"
ch5chstntdn9="R5 CH15 9 CH STD OTHERSPECIFY"
ch5chstntat1="R5 CH16 1 NO CH ST SP UNSAFE"
ch5chstntat2="R5 CH16 2 NO CH ST PRXY UNSAFE"
ch5chstntat3="R5 CH16 3 NO CH ST INTV UNSAFE"
ch5chstntat4="R5 CH16 4 NO CH ST SP UNAB2UNDST"
ch5chstntat9="R5 CH16 9 NO CH ST OTHER SPEC"
gr5handtstd1="R5 GR3 GRIP1 TEST WHICH HAND"
gr5adjgr1ps3="R5 GR4 GRIP1POSITION ADJUST TO 3"
gr5grp1reslt="R5 GR5 GRIP STRENGTH 1 RESULT"
gr5grp1rdng="R5 GR6 GRP1 DISPLAY READING"
gr5grp1noat1="R5 GR7 1 SP FELT UNSAFE"
gr5grp1noat2="R5 GR7 2 PROXY FELT UNSAFE"
gr5grp1noat3="R5 GR7 3 INTERVIEWR FELT UNSAFE"
gr5grp1noat4="R5 GR7 4 SP UNABLE 2 UNDERSTAND"
gr5grp1noat9="R5 GR7 9 OTHER SPECIFY"
gr5handtstd2="R5 GR8 GRIP2 TEST WHICH HAND"
gr5adjgr2ps3="R5 GR9 GRIP2POSITION ADJUST TO 3"
gr5grp2reslt="R5 GR10GRIP STRENGTH 2 RESULT"
gr5grp2rdng="R5 GR11GRP2 DISPLAY READING"
gr5grp2noat1="R5 GR12 1 SP FELT UNSAFE"
gr5grp2noat2="R5 GR12 2 PROXY FELT UNSAFE"
gr5grp2noat3="R5 GR12 3 INTERVIEWR FELT UNSAFE"
gr5grp2noat4="R5 GR12 4 SP UNABLE 2 UNDERSTAND"
gr5grp2noat9="R5 GR12 9 OTHER SPECIFY"
wc5measdiff1="R5 WC2 1 MEAS DIFF NONE"
wc5measdiff2="R5 WC2 2 MEAS DIFF DIFF BREATH"
wc5measdiff3="R5 WC2 3 MEAS DIFF NOHOLD BREATH"
wc5measdiff4="R5 WC2 4 MEAS DIFF EFFORT PAIN"
wc5measdiff5="R5 WC2 5 MEAS DIFF EFFORT OTHER"
wc5measdiff6="R5 WC2 6 MEAS DIFF LOCATE NAVEL"
wc5measdiff9="R5 WC2 9 MEAS DIFF OTHER SPECIFY"
wc5waistrslt="R5 W3 WAIST CIRCUMFRNC RESULTS"
wc5wstmsrinc="R5 W4A WAIST MEASURE INCHES"
wc5wstmsrqrt="R5 W4B WAIST MEASURE QTR INCHES"
wc5wstbulkcl="R5 WC5 BULKY CLOTHING WORN"
wc5whomeasur="R5 WC6 WHO MEASURED"
wc5wstpostn="R5 WC7 POSITION 4 WAIST MEASURE"
wc5wstnotat1="R5 WC8 1 NO WC SP FELT UNSAFE"
wc5wstnotat2="R5 WC8 2 NO WC PROXY UNSAFE"
wc5wstnotat3="R5 WC8 3 NO WC INTERVIEWR UNSAFE"
wc5wstnotat4="R5 WC8 4 NO WC SP UNABLE2UNDRSTD"
wc5wstnotat5="R5 WC8 5 NO WC SP REFUSED"
wc5wstnotat9="R5 WC8 9 NO WC OTHER SPECIFY"
pk5pkarf1pos="R5 PK2 PEAK AIR FLOW 1 POSITION"
pk5pkarfl1ef="R5 PK3 PK AIR FLW 1 EFFORT GIVEN"
pk5pkarfl1rs="R5 PK4 PEAK AIR FLOW 1 RESULT"
pk5pkarfl1rd="R5 PK5 PEAK AIR FLOW 1 READING"
pk5pk1noatt1="R5 PK6 1 PEAK NO SP FELT UNSAFE"
pk5pk1noatt2="R5 PK6 2 PEAK NO PROXY UNSAFE"
pk5pk1noatt3="R5 PK6 3 PEAK NO INTERVWR UNSAFE"
pk5pk1noatt4="R5 PK6 4 PEAK NO SP UNABL2UNDSTD"
pk5pk1noatt9="R5 PK6 9 PEAK NO OTHER SPECIFY"
pk5paf2posit="R5 PK7 PEAK AIR FLOW 2 POSITION"
pk5pkarfl2ef="R5 PK8 PEAK AIR FLW 2 EFFRT GIVN"
pk5pkarfl2rs="R5 PK9 PEAK AIR FLOW 2 RESULT"
pk5pkarfl2rd="R5 PK10 PEAK AIR FLOW 2 READING"
pk5pk2noatt1="R5 PK11 1 PEAK NO SP FELT UNSAFE"
pk5pk2noatt2="R5 PK11 2 PEAK NO PROXY UNSAFE"
pk5pk2noatt3="R5 PK11 3 PEAK NO INTRVWR UNSAFE"
pk5pk2noatt4="R5 PK11 4 PEAK NO SP UNABL2UNDST"
pk5pk2noatt9="R5 PK11 9 PEAK NO OTHER SPECIFY"
cl5endtimhrs="R5 CL1 HRS END TIME HOURS"
cl5endtimmin="R5 CL1 MINS END TIME MINUTES"
cl5endtmampm="R5 CL1 AMPM END TIME AM OR PM"
r5dnhatssppb="R5 D NHATS SPPB SCORE"
r5dnhatsbasc="R5 D NHATS BALANCE SCORE"
r5dnhatswksc="R5 D NHATS WALK SCORE"
r5dnhatschsc="R5 D NHATS REPEAT CHAIR SCORE"
r5dnhatsgrav="R5 D NHATS AVG GRIP SCORE"
r5dnhatsgrb="R5 D NHATS BEST GRIP SCORE"
r5dnhatspkav="R5 D NHATS AVG AIR FLOW SCORE"
r5dnhatspkb="R5 D NHATS BEST AIR FLOW SCORE"
r5dsppbmiss="R5 D REASON MISSING SPPB"
r5dorigsppb="R5 D ORIGINAL SPPB SCORE"
r5dorigbasc="R5 D ORIGINAL BALNCE SCORE"
r5dorigwksc="R5 D ORIGINAL WALK SCORE"
r5dorigchsc="R5 D ORIGINAL REPEAT CHAIR SCORE"
hw5currweigh="R5 HW2 YOU CURRENTLY WEIGH"
hw5weighat50="R5 HW3 WEIGH AT ABOUT AGE 50"
hw5lst10pnds="R5 HW4 LOST 10 POUNDS IN LAST YR"
hw5trytolose="R5 HW5 WERE YOU TRYNG LOSE WEGHT"
hw5howtallft="R5 HW7 HOW TALL ARE YOU FEET"
hw5howtallin="R5 HW8 HOW TALL ARE YOU INCHES"
hw5tal50feet="R5 HW9 HOW TALL AT AGE 50 FEET"
hw5tal50inch="R5 HW10 HOW TALL AT AGE 50 INCHS"
el5borninus="R5 EL1 WERE YOU BORN IN THE US"
el5hlthchild="R5 EL5 YOUR HEALTH AS CHILD"
el5fingrowup="R5 EL6 WELL OFF FINANLY GROWG UP"
el5lvbhpar15="R5 EL7 LIV W BTH PRNTS TO AGE 15"
el5lvwmofaor="R5 EL8 LIV W MOTHER FATHR OR OTH"
el5higstschl="R5 EL10 HGHST DGREE SCOOL COMPLD"
el5mothalive="R5 EL11 YOUR MOTHER STILL LIVING"
el5fathalive="R5 EL12 YOUR FATHER STILL LIVING"
el5dsameres="R5 D CITY STATE NOW AND AGE 15 WHEN ADDED"
el5dage2us="R5 D AGE CAME TO US WHEN ADDED"
rl5condspanh="R5 RL5 INTRVIW CONDCTD IN SPANSH"
rl5spkothlan="R5 RL6 SPEAK LANG OTH THN ENGLSH"
rl5unspokeng="R5 RL7 HOW UNDRSTND SPOKEN ENGL"
rl5spkengwel="R5 RL8 HOW WELL SPEAK ENGLISH"
rl5dracehisp="R5 D RACE AND HISPANIC ETHNICITY"
va5serarmfor="R5 VA1 SERVED IN ARMED FORCES"
va5memnatgrd="R5 VA3 MEMBER OF NATIONAL GUARD"
va5disability="R5 VA4 SERVICE RELATED DISABILITY"
wb5offelche1="R5 WB1 OFTEN YOU FEEL CHEERFUL"
wb5offelche2="R5 WB1 OFTEN YOU FEEL BORED"
wb5offelche3="R5 WB1 OFTEN YOU FEEL FULLOFLIFE"
wb5offelche4="R5 WB1 OFTEN YOU FEEL UPSET"
wb5truestme1="R5 WB2 SP LIFE HAS MEANING PURPS"
wb5truestme2="R5 WB2 SP FEELS CONFIDENT"
wb5truestme3="R5 WB2 SP GAVE UP IMPROVING LIFE"
wb5truestme4="R5 WB2 SP LIKES LIVING SITUATION"
wb5ageyofeel="R5 WB3 AGE YOU FEEL MOST OF TIME"
wb5agrwstmt1="R5 WB4 SP SELF DETERMINATION"
wb5agrwstmt2="R5 WB4 SP WANTS-FINDS WAY TO DO"
wb5agrwstmt3="R5 WB4 SP ADJUSTS TO CHANGE"
ip5covmedcad="R5 IP1 COVERD BY MEDICARE PART D"
ip5otdrugcov="R5 IP2 DRUG COVERG SOME OTHR WAY"
ip5mgapmedsp="R5 IP3 MEDIGAP OR MEDICARE SUPP"
ip5cmedicaid="R5 IP4 COV BY STATE MEDICAID PRG"
ip5covtricar="R5 IP5 COVERED BY TRICARE"
ip5nginslast="R5 IP5A HAVE LTC INS FROM LAST INT"
ip5nginsnurs="R5 IP6 NONGOV INSR FOR NURS HOME"
ip5typcarco1="R5 IP7 LTC INS NURSNG HOME COVD"
ip5typcarco2="R5 IP7 LTC INS ASSISTD LVNG COVD"
ip5typcarco3="R5 IP7 LTC INS HOME HEALTH COVD"
ip5paypremms="R5 IP8 HOW MUCH PAY IN PREMIUMS"
ip5longhadpl="R5 IP9 HOW LONG HAD THIS POLICY"
ip5numyears="R5 IP9A NUMBER OF YEARS"
ip5agepurpol="R5 IP9B AGE WHEN PURCHSD POLICY"
lf5workfpay="R5 LF1 WORKED FOR PAY RECENTLY"
lf5abstlstwk="R5 LF2 ABSENT FRM JOB LAST WEEK"
lf5wrkplstmn="R5 LF3 WORK FOR PAY IN LST MONTH"
lf5mrthnonjb="R5 LF4 MOR THN ONE JOB LAST WEEK"
lf5hrswkwork="R5 LF5 HRS PR WEEK WORK MAIN JOB"
lf5hrwrkltwk="R5 LF6 HOURS WORK LAST WEEK"
lf5hrwrklstw="R5 LF7 HOW MNY HOURS DID YOU WRK"
lf5oftpaid="R5 LF8 HOW OFTN PAID ON MAIN JOB"
lf5lstpaychk="R5 LF9 HOW MUCH LAST PAYCHECK"
lf5pychkamnt="R5 LF9A PAYCHECK AMOUNT"
lf5perhrpay="R5 LF9B PAY PER HOUR"
lf5perdaypay="R5 LF9C PAY PER DAY"
lf5ernfrmwrk="R5 LF10 AMT EARN FRM WRK LST MTH"
lf5occupaton="R5 LF11 OCCUPATION MOST OF LIFE"
lf5doccpctgy="R5 D LONGEST OCCUPATION CATEGORY"
lf5diffwrknw="R5 LF12 DO THS WRK SOMETHNG DIFF"
lf5doccup="R5 D CURRENT OCCUPATION CATEGORY  "
lf5huswifwrk="R5 LF13 HUSB WIFE PARTN PAY WORK"
lf5huwpaearn="R5 LF14 HUS WIFE PAR PAY LAT MTH"
hp5ownrentot="R5 HP1 OWN RENT OR OTHER"
hp5mrtpadoff="R5 HP2 MORTGAGE PAID OFF"
hp5mthlymort="R5 HP3 MORTGAGE PAYMNT EACH MNTH"
hp5mortpaymt="R5 HP3A MORTGAGE PAYMENT AMOUNT"
hp5whnpayoff="R5 HP3B WHEN EXPCT PAY OFF MORTG"
hp5amtstlowe="R5 HP3C HOW MUCH STILL OWE"
hp5amoutowed="R5 HP3D THE AMOUNT OWED IS"
hp5homevalue="R5 HP4 PRESENT VALUE OF HOME"
hp5homvalamt="R5 HP4A HOME VALUE AMOUNT"
hp5payrent="R5 HP5 DO YOU PAY RENT"
hp5rentamt="R5 HP6 RENT PAID EACH MONTH"
hp5rentamout="R5 HP6A RENT AMOUNT"
hp5sec8pubsn="R5 HP7 HME SEC 8 PUBL SENOR HOUS"
ia5recsspa1="R5 IA1 SP REC SOCIAL SECURITY"
ia5recsspa2="R5 IA1 SPOUSE PART REC SOC SEC"
ia5recsspa3="R5 IA1 NO SOC SECURTY PAYMNT REC"
ia5howrecssp="R5 IA2 HOW REC SOC SEC PAY"
ia5recssils1="R5 IA4 SP RECEIVD SSI LAST MONTH"
ia5recssils2="R5 IA4 SPOUSE PRT REC SSI LST MO"
ia5recssils3="R5 IA4 NO SSI RECEIVD LAST MONTH"
ia5rvapayls1="R5 IA5 SP REC PAY FRM VA LAST MO"
ia5rvapayls2="R5 IA5 SPOUS PA REC VA PAY LSTMO"
ia5rvapayls3="R5 IA5 NO VA PAY REC LAST MONTH"
ia5penjobou1="R5 IA6 SP HAS PENSION PLAN"
ia5penjobou2="R5 IA6 SPOUSE HAS PENSION PLAN"
ia5penjobou3="R5 IA6 NO PENSION PLAN"
ia5iraothac1="R5 IA7 SP HAS IRA OTH RETIRE ACC"
ia5iraothac2="R5 IA7 SPOUSE HAS IRA OTHR ACC"
ia5iraothac3="R5 IA7 NO IRA OTHR RETIRE ACCT "
ia5mutfdstk1="R5 IA8 SP OWNS MUTUAL FUND STOCK"
ia5mutfdstk2="R5 IA8 SPOUSE OWNS FUNDS STOCK"
ia5mutfdstk3="R5 IA8 SP SPOUSE OWN FUNDS STOCK"
ia5mutfdstk4="R5 IA8 NO FUNDS OR STOCK OWNED"
ia5ownbond1="R5 IA9 SP OWNS BONDS"
ia5ownbond2="R5 IA9 SPOUSE OWNS BONDS"
ia5ownbond3="R5 IA9 SP SPOUSE OWN BONDS"
ia5ownbond4="R5 IA9 NO BONDS OWNED"
ia5bnkacccd1="R5 IA10 SP OWNS CHECK ACCT "
ia5bnkacccd2="R5 IA10 SPOUSE OWNS CHECK ACCT"
ia5bnkacccd3="R5 IA10 SP SPOUSE OWN CHECK ACCT"
ia5bnkacccd4="R5 IA10 NO CHECK ACCT OWNED"
ia5bnkacccd5="R5 IA10 SP OWNS SAVINGS ACCT "
ia5bnkacccd6="R5 IA10 SPOUSE OWNS SAVING ACCT"
ia5bnkacccd7="R5 IA10 SP SPOUSE OWN SAVNG ACT"
ia5bnkacccd8="R5 IA10 NO SAVINGS ACCT OWNED"
ia5bnkacccd9="R5 IA10 SP OWNS CDS "
ia5bnkaccc10="R5 IA10 SPOUSE OWNS CDS"
ia5bnkaccc11="R5 IA10 SP SPOUSE OWN CDS"
ia5bnkaccc12="R5 IA10 NO CDS OWNED"
ia5realestt1="R5 IA13 SP OWNS REAL ESTATE"
ia5realestt2="R5 IA13 SPOUSE OWNS REAL ESTATE"
ia5realestt3="R5 IA13 SP SPOUSE OWN REAL ESTTE"
ia5realestt4="R5 IA13 NO REAL ESTATE OWNED"
ia5ssrrpymnt="R5 IA14 RECENT MTHLY SS RR PYMNT"
ia5ssrrjtamt="R5 IA14A JOINT SS RR AMOUNT"
ia5ssrrjtest="R5 IA14B ESTMT JOINT SSRR AMOUNT"
ia5ssrrspamt="R5 IA15A SP SS RR AMOUNT"
ia5ssrrspest="R5 IA15B ESTIMATE SP SS RR AMT"
ia5ssrrptamt="R5 IA16A PARTNER SS RR AMT"
ia5ssrrptest="R5 IA16B ESTIMT PARTNR SS RR AMT"
ia5ssipymnt="R5 IA17 RECENT MTHLY SSI PAYMENT"
ia5ssijtamt="R5 IA17A JOINT SSI AMT"
ia5ssijtest="R5 1A17B ESTIMATE JOINT SSI AMT"
ia5ssispamt="R5 IA18A SP SSI AMOUNT"
ia5ssispest="R5 IA8B ESTIMATE SP SSI AMOUNT"
ia5ssiptamt="R5 IA19A PARTNR SSI AMOUNT"
ia5ssiptest="R5 IA19B ESTIMATE PARTNR SSI AMT"
ia5vapymnt="R5 IA20 RECENT MNTHLY VA PAYMENT"
ia5vajtamt="R5 IA20A JOINT VA AMOUNT"
ia5vajtest="R5 IA20B ESTIMAT JOINT VA AMOUNT"
ia5vaspamt="R5 IA21A SP VA AMOUNT"
ia5vaspest="R5 IA21B ESTIMATE SP VA AMOUNT"
ia5vaptamt="R5 IA22A PARTNR VA AMOUNT"
ia5vaptest="R5 IA22B ESTIMATE PARTNR VA AMT"
ia5penpymt="R5 IA23 RCNT MTH JOBPENSION PYMT"
ia5penjtamt="R5 IA23A JOINT JOB PENSION AMT"
ia5penjtest="R5 IA23B EST JOINT JOB PENSN AMT"
ia5penspamt="R5 IA24A SP JOB PENSION AMOUNT"
ia5penspest="R5 IA24B EST SP JOB PENSION AMT"
ia5penptamt="R5 IA25A PARTNR JOB PENSN AMOUNT"
ia5penptest="R5 IA25B EST PARTNR JOB PEN AMT"
ia5retworth="R5 IA26 RETIREMENT ACCOUNT WORTH"
ia5retjtwrt="R5 IA26A JOINT RETIR ACCT WORTH"
ia5retjtest="R5 IA26B EST JOINT RET ACCT WRTH"
ia5retspwrt="R5 IA27A SP RETIREMENT ACCT WRTH"
ia5retspest="R5 IA27B EST SP RET ACCT WORTH"
ia5retptwrt="R5 IA28A PRTNR RET ACCT WORTH"
ia5retptest="R5 IA28B EST PARTNR ACCT WORTH"
ia5rtlmwdrw="R5 IA29 RETRMNT WDRW AMT LST MTH"
ia5rtlmjtwdr="R5 IA29A JOINT RET WDRW LST MTH"
ia5rtlmjtest="R5 IA29B EST JONT RET WDR LS MTH"
ia5rtlmspwdr="R5 IA30A SP RET WDRWL LAST MONTH"
ia5rtlmspest="R5 IA30B EST SP RET WDR LST MNTH"
ia5rtlmptwdr="R5 IA31A PARTNR RET WDR LST MTH"
ia5rtlmptest="R5 IA31B EST PARTNR WDR LST MTH"
ia5rtyrwdrw="R5 IA32 RETRMNT WDRWL AMT LST YR"
ia5rtyrjtamt="R5 IA32A AMT JOINT RET WDR LS YR"
ia5rtyrjtest="R5 IA32B EST JOINT RET WDR LS YR"
ia5rtyrspamt="R5 IA33A SP AMT RCVWDR RET LS YR"
ia5rtyrspest="R5 IA33B EST SP RCVWDR RET LS YR"
ia5rtyrptamt="R5 IA34A PARTNR RCVWDR RET LS YR"
ia5rtyrptest="R5 IA34B EST PRTNR WDR RET LS YR"
ia5skbdwrth="R5 IA35 NONRETR STKS BNDS WRTH"
ia5skbdjtwrt="R5 IA35A JOINT STKS BNDS WRTH"
ia5skbdjtest="R5 IA35B EST JOINT STKS BNDS WRT"
ia5bndjtest="R5 IA35C EST JOINT ONLY BNDS WRT"
ia5skbdspwrt="R5 IA36A SP STKS BONDS WRTH"
ia5skbdspest="R5 IA36B EST SP STKS BNDS WRTH"
ia5bndspest="R5 IA36C EST SP ONLY BNDS WRTH"
ia5skbdptwrt="R5 IA37A PARTNR STKS BNDS WRTH"
ia5skbdptest="R5 IA37B PART EST STKS BNDS WRTH"
ia5bndptest="R5 IA37C PART EST ONLY BNDS WRTH"
ia5bkcdwrth="R5 IA38 BANK ACCT CD WORTH"
ia5bkcdjtwrt="R5 IA38A JOINT BNK ACCT CD WRTH"
ia5bkcdjtest="R5 IA38B EST JOINT BNK CD WRTH"
ia5bnkjtest="R5 IA38C EST JOINT BNK NO CD WRT"
ia5bkcdspwrt="R5 IA39A SP BNK CDS WORTH"
ia5bkcdspest="R5 IA39B SP EST BNK ACCT CD WRTH"
ia5bnkspest="R5 IA39C SP EST BNK NO CD WRTH"
ia5bkcdptwrt="R5 IA40A PARTNR BNK ACCT CD WRTH"
ia5bkcdptest="R5 IA40B EST PARTNR BNK CD WRTH"
ia5bnkptest="R5 IA40C EST PART BNK NO CD WRTH"
ia5itdvinc="R5 IA41 AMT INT DIV INCOME LS YR"
ia5itdvjtamt="R5 IA41A JOINT INT DIV INC LS YR"
ia5itdvjtest="R5 IA41B EST JNT INTDV INC LS YR"
ia5itdvspamt="R5 IA42A SP INT DIV INCOME LS YR"
ia5itdvspest="R5 IA42B EST SP INTDIV INC LS YR"
ia5itdvptamt="R5 IA43A PART INT DIV INC LS YR"
ia5itdvptest="R5 IA43B ESTPRT INT DV INC LS YR"
ia5brewrt="R5 IA44 BUSINESS REALESTATE WRTH"
ia5brejtwrt="R5 IA44A JOINT BUS REAL WRTH"
ia5brejtest="R5 IA44B EST JOINT BUS REAL WRTH"
ia5brespwrt="R5 IA45A SP BUS REAL WRTH"
ia5brespest="R5 IA45B EST SP BUS REAL WRTH "
ia5breptwrt="R5 IA46A PART BUS REAL WRTH"
ia5breptest="R5 IA46B EST PART BUS RE WRTH"
ia5breiinc="R5 IA47 BUS REALESTATE INC LS YR"
ia5breijtamt="R5 IA47A JOINT BUS RE INC LS YR"
ia5breijtest="R5 IA47B EST JNT BUS RE INC LSYR"
ia5breispamt="R5 IA48A AMT SP BUS RE INC LS YR"
ia5breispest="R5 IA48B EST SP BUS RE INC LS YR"
ia5breiptamt="R5 IA49A PART BUS RE INC LS YR"
ia5breiptest="R5 IA49B EST PRT BS RE INC LS YR"
ia5totinc="R5 IA50 TOTAL INCOME"
ia5toincimf="R5 F IMPUTED TOTAL INC FLG"
ia5toincim1="R5 IA50 IMPUTED TOTAL INC1"
ia5toincim2="R5 IA50 IMPUTED TOTAL INC2"
ia5toincim3="R5 IA50 IMPUTED TOTAL INC3"
ia5toincim4="R5 IA50 IMPUTED TOTAL INC4"
ia5toincim5="R5 IA50 IMPUTED TOTAL INC5"
ia5toincesjt="R5 IA51A JOINT EST TOT INCOME"
ia5eincimjf="R5 F IMPTD JOINT EST TOT INC FLG"
ia5eincimj1="R5 IA51A IMP EST JOINT TOT INC1"
ia5eincimj2="R5 IA51A IMP EST JOINT TOT INC2"
ia5eincimj3="R5 IA51A IMP EST JOINT TOT INC3"
ia5eincimj4="R5 IA51A IMP EST JOINT TOT INC4"
ia5eincimj5="R5 IA51A IMP EST JOINT TOT INC5"
ia5toincessg="R5 IA51B SNGLE EST TOT INC "
ia5eincimsf="R5 F IMPUTED SGL EST TOT INC FLG"
ia5eincims1="R5 IA51B IMP EST SP SGL TOT INC1"
ia5eincims2="R5 IA51B IMP EST SP SGL TOT INC2"
ia5eincims3="R5 IA51B IMP EST SP SGL TOT INC3"
ia5eincims4="R5 IA51B IMP EST SP SGL TOT INC4"
ia5eincims5="R5 IA51B IMP EST SP SGL TOT INC5"
co5owncartrv="R5 CO1 OWN ANY CARS TRUCKS VANS"
co5manyvhcls="R5 CO2 HOW MANY VEHICLES OWN"
co5valuevehi="R5 CO3 VALUE HOW MUCH WOLD BRING"
co5vehivalue="R5 CO3A VEHICLE VALUE"
ew5pycredbal="R5 EW1 PAY OFF CREDIT CARD BALAN"
ew5crecardeb="R5 EW2 TOTAL CREDIT CARD DEBT"
ew5credcdmed="R5 EW3 CREDIT CARD MEDICAL CARE"
ew5amtcrdmed="R5 EW4 AMT ON CARDS FOR MED CARE"
ew5medpaovtm="R5 EW5 MED BILLS PAID OVERTIME"
ew5ampadovrt="R5 EW6 AMT FOR MED BILL OVR TIME"
ew5finhlpfam="R5 EW7 FINANCIAL HELP FRM FAMILY"
ew5whohelfi1="R5 EW8 CHILD HELPED FINANCIALLY"
ew5whohelfi2="R5 EW8 OTHER HELPED FINANCIALLY"
ew5atchhelyr="R5 EW10 AMT FROM CHILDR LST YR"
ew5fingftfam="R5 EW11 FINANCIAL GIFTS TO FAMLY"
ew5whregoth1="R5 EW12 SP GAVE CHILD FINCL HLP"
ew5whregoth2="R5 EW12 SP GAVE GRANDCHD FIN HLP"
ew5whregoth3="R5 EW12 SP GAVE OTHR FINANCL HLP"
ew5amthlpgiv="R5 EW14 AMOUNT OF HELP GIVEN"
ew5progneed1="R5 EW15 SP RECEIVD FOOD STAMPS"
ew5progneed2="R5 EW15 SP REC OTHR FOOD ASST"
ew5progneed3="R5 EW15 SP REC GAS ENERGY ASST"
ew5mealskip1="R5 EW16 SKIP MEALS NO MONEY"
ew5mealskip2="R5 EW16 SKIP MEALS HOW OFTEN"
ew5nopayhous="R5 EW18 NO MONEY FOR HOUSING"
ew5nopayutil="R5 EW18 NO MONEY FOR UTILITIES"
ew5nopaymed="R5 EW18 NO MONEY FOR MEDICAL"
ls5evdayact1="R5 LS1 EATING W OUT HELP SP EQUP"
ls5evdayact2="R5 LS1 GET IN OUT BED W OUT HELP"
ls5evdayact3="R5 LS1 GET IN OUT CHR W OUT HELP"
ls5evdayact4="R5 LS1 WALK INSIDE WITHOUT HELP"
ls5evdayact5="R5 LS1 GO OUTSDE W OUT HLP SP EQ"
ls5evdayact6="R5 LS1 DRESSING WITHOUT HELP"
ls5evdayact7="R5 LS1 BATHING WITHOUT HELP"
ls5evdayact8="R5 LS1 TOILETING WITHOUT HELP"
ls5ableto1="R5 LS2 PREPARE MEALS W OUT HELP"
ls5ableto2="R5 LS2 LAUNDRY WITHOUT HELP"
ls5ableto3="R5 LS2 SP ABLE LIGHT HOUSEWORK"
ls5ableto4="R5 LS2 SHOP FOR GROC WOUT HELP"
ls5ableto5="R5 LS2 SP ABLE MANAGE MONEY"
ls5ableto6="R5 LS2 SP TAKE MEDS WOUT HELP"
ls5ableto7="R5 LS2 SP MAKE TELEPHONE CALLS"
ls5diskefrm1="R5 LS3 DIS KEEPS FROM MEAL PREP"
ls5diskefrm2="R5 LS3 DIS KEEPS FROM LAUNDRY"
ls5diskefrm3="R5 LS3 DIS KEEPS FRM LGHT HOUSWK"
ls5diskefrm4="R5 LS3 DIS KEEPS FRM SHOP GROC"
ls5diskefrm5="R5 LS3 DIS KEEPS FRM MANAGE MONY"
ls5diskefrm6="R5 LS3 DIS KEEPS FROM TAKE MEDS"
ls5diskefrm7="R5 LS3 DIS KEEPS FROM TELEPHONE"
ir5intlang="R5 IR1A1 INTERVIEW LANGUAGE"
ir5spattitud="R5 IR2 SP ATTITUDE TOWARD INTVW"
ir5undrstand="R5 IR3 SP UNDERSTAND QUESTION"
ir5sppresent="R5 IR4 AMT OF INTERVIW SP PRESNT"
ir5spnotprs1="R5 IR5 REASON SP NOT PRESENT_SLEEP "
ir5spnotprs2="R5 IR5 REASON SP NOT PRESENT_2ILL "
ir5spnotprs3="R5 IR5 REASON SP NOT PRESENT_ALZH "
ir5spnotprs4="R5 IR5 REASON SP NOT PRESENT_PRXYREQ "
ir5spnotprs5="R5 IR5 REASON SP NOT PRESENT_INFCLTY "
ir5spnotprs6="R5 IR5 REASON SP NOT PRESENT_OTHSPFY "
ir5intvwhlp="R5 IR6 ANYONE HELP WITH INTVW"
ir5prsnhlp1="R5 IR6A SPOUSE HELPED WITH INTVW"
ir5prsnhlp2="R5 IR6A CHILD HELPED WITH INTVW"
ir5prsnhlp3="R5 IR6A RELATIVE HELP WITH INTVW"
ir5prsnhlp4="R5 IR6A FRIEND HELPED WITH INTVW"
ir5prsnhlp5="R5 IR6A STAFF HELPED WITH INTVW"
ir5prsnhlp6="R5 IR6A AIDE HELPED WITH INTVW"
ir5prsnhlp91="R5 IR6A OTHER HELPED WITH INTVW"
ir5demolang1="R5 IR10B PHYS ACT DEMO SAFETY TRANS"
ir5sessions="R5 IR12 MORE ONE INTVW SESSION"
ir5sessrsn1="R5 IR12A MORE 1 SESSION SP TIRED"
ir5sessrsn2="R5 IR12A MORE 1 SESSION SP ILL"
ir5sessrsn3="R5 IR12A MORE 1 SESSION SCHEDULE"
ir5sessrsn91="R5 IR12A MORE 1 SESSION OTHER"
ir5conhomapt="R5 IR12C INTRV CONDTD AT HME/APT"
ir5insidhome="R5 IR12E GO INSIDE HOME/APT/UNIT"
ir5condihom1="R5 IR13 PAINT PEELING IN SP HOME"
ir5condihom2="R5 IR13 PESTS IN SP HOME"
ir5condihom3="R5 IR13 BROKN FURNITURE SP HOME"
ir5condihom4="R5 IR13 FLOORING NEEDS REPAIR"
ir5condihom5="R5 IR13 HOME OTHR TRIPPING HAZRD"
ir5clutterr1="R5 IR14 CLUTTR IN INTERVIEW ROOM"
ir5clutterr2="R5 IR14 CLUTTR IN OTHR SP ROOMS"
ir5areacond1="R5 IR15 LITTER GLASS ON SDWLK ST"
ir5areacond2="R5 IR15 GRAFFITI ON BUILDG WALLS"
ir5areacond3="R5 IR15 VACANT HOUSES OR STORES"
ir5condhome1="R5 IR16 BROKEN WINDOWS IN HOME"
ir5condhome2="R5 IR16 CRUMBLNG FOUNDTN IN HOME"
ir5condhome3="R5 IR16 MISSNG BRCKS SIDNG IN HM"
ir5condhome4="R5 IR16 ROOF PROBLEM IN HOME"
ir5condhome5="R5 IR16 BROKEN STEPS TO HOME"
ir5condhome6="R5 IR16 CONTINUOUS SIDEWALKS"
fq5dfacdescr="R5 FQ6 FACILITY TYPE"
fq5dosfacd="R5 FQ6A OTHER SPECIFY FAC TYPE"
fq5prtlivnam="R5 FQ8 FAC NM DIFF4PLC SP LIVES"
fq5dfacarea="R5 FQ10 FACILITY AREA SP LIVES"
fq5dosfaca="R5 FQ10A OTHER SPECIFY FAC AREA"
fq5assdnrsng="R5 FQ11 ASSIST LIV OR NURSG HOME"
fq5othrlevls="R5 FQ12 OTH LEVELS OF CARE AVAIL"
fq5whotlevl1="R5 FQ13 INDEPNDNT LIV CARE AVAIL"
fq5whotlevl2="R5 FQ13 ASSISTED LVNG CARE AVAIL"
fq5whotlevl3="R5 FQ13 ALZHEIMER CARE AVAIL"
fq5whotlevl4="R5 FQ13 NURSING HOME CARE AVAIL"
fq5whotlevl5="R5 FQ13 OTHR SPECIFY CARE AVAIL"
fq5servaval1="R5 FQ15 MEALS AVAIL"
fq5servaval2="R5 FQ15 HELP WITH MEDS AVAIL"
fq5servaval3="R5 FQ15 HELP W BATH DRESS AVAIL"
fq5servaval4="R5 FQ15 LAUNDRY SERVCS AVAIL"
fq5servaval5="R5 FQ15 HOUSEKEEPING SERV AVAIL"
fq5servaval6="R5 FQ15 TRANSPRT MED CARE PROV"
fq5servaval7="R5 FQ15 TRANSPRT TO STORE EVENT"
fq5servaval10="R5 FQ15 FITNESS CENTER AVAIL"
fq5servaval11="R5 FQ15 WALKING AREA AVAIL"
fq5servaval8="R5 FQ15 RECREATIONAL FAC AVAIL"
fq5servaval9="R5 FQ15 SOCIAL EVENTS AVAIL"
fq5servaval12="R5 FQ15 ONSITE HEALTH AVAIL"
fq5servaval13="R5 FQ15 MED EMERGENCY SYSTEM AVAIL"
fq5paysourc1="R5 FQ16 SP OR SP FAMILY PAYMENT"
fq5paysourc2="R5 FQ16 SOC SEC SSI PAYMENT"
fq5paysourc3="R5 FQ16 MEDICAID PAYMENT"
fq5paysourc4="R5 FQ16 MEDICARE PAYMENT"
fq5paysourc5="R5 FQ16 PRIVATE INSURANCE PAYMNT"
fq5paysourc6="R5 FQ16 OTHR GOVT PAYMENT"
fq5totalpaym="R5 FQ17 TOTAL PAYMENT FOR CARE"
fq5mnthlyamt="R5 FQ18 TOT MTHLY AMT FOR CARE"
fq5primpayer="R5 FQ19 PRIMARY PAYER FOR CARE"
fq5govsource="R5 FQ20 GOVERNMENT SOURCE"
fq5dlocsp="R5 D FQ6 6A 10 10A FOR SAMP WGT "
w5anfinwgt0="R5 FINAL ANALYTIC WGT FULL SAMP"
w5anfinwgt1="R5 FINAL ANALYTIC WGT REP 1"
w5anfinwgt2="R5 FINAL ANALYTIC WGT REP 2"
w5anfinwgt3="R5 FINAL ANALYTIC WGT REP 3"
w5anfinwgt4="R5 FINAL ANALYTIC WGT REP 4"
w5anfinwgt5="R5 FINAL ANALYTIC WGT REP 5"
w5anfinwgt6="R5 FINAL ANALYTIC WGT REP 6"
w5anfinwgt7="R5 FINAL ANALYTIC WGT REP 7"
w5anfinwgt8="R5 FINAL ANALYTIC WGT REP 8"
w5anfinwgt9="R5 FINAL ANALYTIC WGT REP 9"
w5anfinwgt10="R5 FINAL ANALYTIC WGT REP 10"
w5anfinwgt11="R5 FINAL ANALYTIC WGT REP 11"
w5anfinwgt12="R5 FINAL ANALYTIC WGT REP 12"
w5anfinwgt13="R5 FINAL ANALYTIC WGT REP 13"
w5anfinwgt14="R5 FINAL ANALYTIC WGT REP 14"
w5anfinwgt15="R5 FINAL ANALYTIC WGT REP 15"
w5anfinwgt16="R5 FINAL ANALYTIC WGT REP 16"
w5anfinwgt17="R5 FINAL ANALYTIC WGT REP 17"
w5anfinwgt18="R5 FINAL ANALYTIC WGT REP 18"
w5anfinwgt19="R5 FINAL ANALYTIC WGT REP 19"
w5anfinwgt20="R5 FINAL ANALYTIC WGT REP 20"
w5anfinwgt21="R5 FINAL ANALYTIC WGT REP 21"
w5anfinwgt22="R5 FINAL ANALYTIC WGT REP 22"
w5anfinwgt23="R5 FINAL ANALYTIC WGT REP 23"
w5anfinwgt24="R5 FINAL ANALYTIC WGT REP 24"
w5anfinwgt25="R5 FINAL ANALYTIC WGT REP 25"
w5anfinwgt26="R5 FINAL ANALYTIC WGT REP 26"
w5anfinwgt27="R5 FINAL ANALYTIC WGT REP 27"
w5anfinwgt28="R5 FINAL ANALYTIC WGT REP 28"
w5anfinwgt29="R5 FINAL ANALYTIC WGT REP 29"
w5anfinwgt30="R5 FINAL ANALYTIC WGT REP 30"
w5anfinwgt31="R5 FINAL ANALYTIC WGT REP 31"
w5anfinwgt32="R5 FINAL ANALYTIC WGT REP 32"
w5anfinwgt33="R5 FINAL ANALYTIC WGT REP 33"
w5anfinwgt34="R5 FINAL ANALYTIC WGT REP 34"
w5anfinwgt35="R5 FINAL ANALYTIC WGT REP 35"
w5anfinwgt36="R5 FINAL ANALYTIC WGT REP 36"
w5anfinwgt37="R5 FINAL ANALYTIC WGT REP 37"
w5anfinwgt38="R5 FINAL ANALYTIC WGT REP 38"
w5anfinwgt39="R5 FINAL ANALYTIC WGT REP 39"
w5anfinwgt40="R5 FINAL ANALYTIC WGT REP 40"
w5anfinwgt41="R5 FINAL ANALYTIC WGT REP 41"
w5anfinwgt42="R5 FINAL ANALYTIC WGT REP 42"
w5anfinwgt43="R5 FINAL ANALYTIC WGT REP 43"
w5anfinwgt44="R5 FINAL ANALYTIC WGT REP 44"
w5anfinwgt45="R5 FINAL ANALYTIC WGT REP 45"
w5anfinwgt46="R5 FINAL ANALYTIC WGT REP 46"
w5anfinwgt47="R5 FINAL ANALYTIC WGT REP 47"
w5anfinwgt48="R5 FINAL ANALYTIC WGT REP 48"
w5anfinwgt49="R5 FINAL ANALYTIC WGT REP 49"
w5anfinwgt50="R5 FINAL ANALYTIC WGT REP 50"
w5anfinwgt51="R5 FINAL ANALYTIC WGT REP 51"
w5anfinwgt52="R5 FINAL ANALYTIC WGT REP 52"
w5anfinwgt53="R5 FINAL ANALYTIC WGT REP 53"
w5anfinwgt54="R5 FINAL ANALYTIC WGT REP 54"
w5anfinwgt55="R5 FINAL ANALYTIC WGT REP 55"
w5anfinwgt56="R5 FINAL ANALYTIC WGT REP 56"
w5an2011wgt0="R5 FINAL ANALYTIC WGT 2011 COHORT"
w5an2011wgt1="R5 FINAL ANALYTIC WGT 2011 COHORT REP 1"
w5an2011wgt2="R5 FINAL ANALYTIC WGT 2011 COHORT REP 2"
w5an2011wgt3="R5 FINAL ANALYTIC WGT 2011 COHORT REP 3"
w5an2011wgt4="R5 FINAL ANALYTIC WGT 2011 COHORT REP 4"
w5an2011wgt5="R5 FINAL ANALYTIC WGT 2011 COHORT REP 5"
w5an2011wgt6="R5 FINAL ANALYTIC WGT 2011 COHORT REP 6"
w5an2011wgt7="R5 FINAL ANALYTIC WGT 2011 COHORT REP 7"
w5an2011wgt8="R5 FINAL ANALYTIC WGT 2011 COHORT REP 8"
w5an2011wgt9="R5 FINAL ANALYTIC WGT 2011 COHORT REP 9"
w5an2011wgt10="R5 FINAL ANALYTIC WGT 2011 COHORT REP 10"
w5an2011wgt11="R5 FINAL ANALYTIC WGT 2011 COHORT REP 11"
w5an2011wgt12="R5 FINAL ANALYTIC WGT 2011 COHORT REP 12"
w5an2011wgt13="R5 FINAL ANALYTIC WGT 2011 COHORT REP 13"
w5an2011wgt14="R5 FINAL ANALYTIC WGT 2011 COHORT REP 14"
w5an2011wgt15="R5 FINAL ANALYTIC WGT 2011 COHORT REP 15"
w5an2011wgt16="R5 FINAL ANALYTIC WGT 2011 COHORT REP 16"
w5an2011wgt17="R5 FINAL ANALYTIC WGT 2011 COHORT REP 17"
w5an2011wgt18="R5 FINAL ANALYTIC WGT 2011 COHORT REP 18"
w5an2011wgt19="R5 FINAL ANALYTIC WGT 2011 COHORT REP 19"
w5an2011wgt20="R5 FINAL ANALYTIC WGT 2011 COHORT REP 20"
w5an2011wgt21="R5 FINAL ANALYTIC WGT 2011 COHORT REP 21"
w5an2011wgt22="R5 FINAL ANALYTIC WGT 2011 COHORT REP 22"
w5an2011wgt23="R5 FINAL ANALYTIC WGT 2011 COHORT REP 23"
w5an2011wgt24="R5 FINAL ANALYTIC WGT 2011 COHORT REP 24"
w5an2011wgt25="R5 FINAL ANALYTIC WGT 2011 COHORT REP 25"
w5an2011wgt26="R5 FINAL ANALYTIC WGT 2011 COHORT REP 26"
w5an2011wgt27="R5 FINAL ANALYTIC WGT 2011 COHORT REP 27"
w5an2011wgt28="R5 FINAL ANALYTIC WGT 2011 COHORT REP 28"
w5an2011wgt29="R5 FINAL ANALYTIC WGT 2011 COHORT REP 29"
w5an2011wgt30="R5 FINAL ANALYTIC WGT 2011 COHORT REP 30"
w5an2011wgt31="R5 FINAL ANALYTIC WGT 2011 COHORT REP 31"
w5an2011wgt32="R5 FINAL ANALYTIC WGT 2011 COHORT REP 32"
w5an2011wgt33="R5 FINAL ANALYTIC WGT 2011 COHORT REP 33"
w5an2011wgt34="R5 FINAL ANALYTIC WGT 2011 COHORT REP 34"
w5an2011wgt35="R5 FINAL ANALYTIC WGT 2011 COHORT REP 35"
w5an2011wgt36="R5 FINAL ANALYTIC WGT 2011 COHORT REP 36"
w5an2011wgt37="R5 FINAL ANALYTIC WGT 2011 COHORT REP 37"
w5an2011wgt38="R5 FINAL ANALYTIC WGT 2011 COHORT REP 38"
w5an2011wgt39="R5 FINAL ANALYTIC WGT 2011 COHORT REP 39"
w5an2011wgt40="R5 FINAL ANALYTIC WGT 2011 COHORT REP 40"
w5an2011wgt41="R5 FINAL ANALYTIC WGT 2011 COHORT REP 41"
w5an2011wgt42="R5 FINAL ANALYTIC WGT 2011 COHORT REP 42"
w5an2011wgt43="R5 FINAL ANALYTIC WGT 2011 COHORT REP 43"
w5an2011wgt44="R5 FINAL ANALYTIC WGT 2011 COHORT REP 44"
w5an2011wgt45="R5 FINAL ANALYTIC WGT 2011 COHORT REP 45"
w5an2011wgt46="R5 FINAL ANALYTIC WGT 2011 COHORT REP 46"
w5an2011wgt47="R5 FINAL ANALYTIC WGT 2011 COHORT REP 47"
w5an2011wgt48="R5 FINAL ANALYTIC WGT 2011 COHORT REP 48"
w5an2011wgt49="R5 FINAL ANALYTIC WGT 2011 COHORT REP 49"
w5an2011wgt50="R5 FINAL ANALYTIC WGT 2011 COHORT REP 50"
w5an2011wgt51="R5 FINAL ANALYTIC WGT 2011 COHORT REP 51"
w5an2011wgt52="R5 FINAL ANALYTIC WGT 2011 COHORT REP 52"
w5an2011wgt53="R5 FINAL ANALYTIC WGT 2011 COHORT REP 53"
w5an2011wgt54="R5 FINAL ANALYTIC WGT 2011 COHORT REP 54"
w5an2011wgt55="R5 FINAL ANALYTIC WGT 2011 COHORT REP 55"
w5an2011wgt56="R5 FINAL ANALYTIC WGT 2011 COHORT REP 56"
w5varstrat="R5 VARIANCE ESTIMATION STRATUM"
w5varunit="R5 VARIANCE ESTIMATION CLUSTER";
run;
