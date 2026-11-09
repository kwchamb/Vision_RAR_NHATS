/* NHATS_Round_11_Combined_PROC_FORMAT_Statement_V2.sas */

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

VALUE RFDK_I
     0 = ' 0 No'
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

    VALUE $RFDK_YN
    '1' = ' 1 Yes'
    '2' = ' 2 No'
   '-7' = '-7 RF'
   '-8' = '-8 DK'
   '-1' = '-1 Inapplicable'
   '-9' = '-9 Missing';

    VALUE RFDK_0N
     1 = ' 1 Yes'
     0 = ' 0 No'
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
    97 = "97 SP REFUSED CLOCK DRAWING"  ;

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

  VALUE W800164W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 RECEIVE ALL TREATMENTS"
    2 = "2 STOP/REJECT ALL TREATMENTS"  ;

  VALUE W800165W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LIVING IN THEIR OWN HOME WITH HELP FROM FRIENDS AND FAMILY"
    2 = "2 LIVING IN THEIR OWN HOME WITH HELP FROM SOMEONE PAID TO COME IN"
    3 = "3 LIVING WITH AN ADULT CHILD"
    4 = "4 LIVING IN AN ASSISTED LIVING FACILITY OR CONTINUING CARE RESIDENCE"
    5 = "5 LIVING IN A NURSING HOME"  ;

  VALUE W800166W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 YES"
    2 = "2 NO"
    3 = "3 DOESNT HAVE ANY MONEY TO PAY A CAREGIVER"
    4 = "4 WOULD NOT USE A PAID CAREGIVER"  ;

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
    2 = "2 NO, SERVICE NOT PROVIDED"  ;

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

  VALUE I2A0019W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 Yes"
    2 = "2 No"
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
   -7 = "-7 RF"
   -8 = "-8 DK"
   -1 = "-1 Inapplicable"
   -9 = "-9 Missing"
    1 = "1 LESS THAN $2,500"
    2 = "2 $2,500 TO LESS THAN $5,000"
    3 = "3 $5,000 TO LESS THAN $10,000"
    4 = "4 $10,000 TO LESS THAN $20,000"
    5 = "5 $20,000 TO LESS THAN $50,000"
    6 = "6 $50,000 OR MORE"  ;
  VALUE dage2us
	0 = "0 Less than age 1"
	997 = "997 Born in US"
    -8 = "-8 DK"
    -7 = "-7 RF"
    -1 = "-1 Inapplicable";
  VALUE locsp
     -9 ="-9 MISSING"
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
	 3 = "3 new residence in round 10"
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
            5 = "5 Help between interviews only"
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
            5 = "5 Use between interviews only "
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
VALUE S000163W
    1 = "1 PRIVACY MORE IMPORTANT"
    2 = "2 SOCIALIZE MORE IMPORTANT"
    3 = "3 BOTH IMPORTANT/CANT CHOOSE/DONT KNOW"
             -1= "-1 Inapplicable"
             -7= "-7 RF"
             -8= "-8 DK"
             -9= "-9 Missing";  

  VALUE S000164W
    1 = "1 SOCIALIZE MORE IMPORTANT"
    2 = "2 PRIVACY MORE IMPORTANT"
    3 = "3 BOTH IMPORTANT/CANT CHOOSE/DONT KNOW"
             -1= "-1 Inapplicable"
             -7= "-7 RF"
             -8= "-8 DK"
             -9= "-9 Missing";  

  VALUE S000165W
    1 = "1 BEING SAFE MORE IMPORTANT"
    2 = "2 HAVING CHOICES MORE IMPORTANT"
    3 = "3 BOTH IMPORTANT/CANT CHOOSE/DONT KNOW"
   -1= "-1 Inapplicable"
   -7= "-7 RF"
   -8= "-8 DK"
   -9= "-9 Missing"  ;

  VALUE S000166W
    1 = "1 HAVING CHOICES MORE IMPORTANT"
    2 = "2 BEING SAFE MORE IMPORTANT"
    3 = "3 BOTH IMPORTANT/CANT CHOOSE/DONT KNOW"
   -1= "-1 Inapplicable"
   -7= "-7 RF"
   -8= "-8 DK"
   -9= "-9 Missing"  ;

  VALUE S000167W
    1 = "1 PRIVACY MORE IMPORTANT"
    2 = "2 BEING SAFE MORE IMPORTANT"
    3 = "3 BOTH IMPORTANT/CANT CHOOSE/DONT KNOW"
    -1= "-1 Inapplicable"
   -7= "-7 RF"
   -8= "-8 DK"
   -9= "-9 Missing" ;

  VALUE S000168W
    1 = "1 BEING SAFE MORE IMPORTANT"
    2 = "2 PRIVACY MORE IMPORTANT"
    3 = "3 BOTH IMPORTANT/CANT CHOOSE/DONT KNOW"
    -1= "-1 Inapplicable"
   -7= "-7 RF"
   -8= "-8 DK"
   -9= "-9 Missing" ;

  VALUE S000169W
    1 = "1 SOCIALIZING MORE IMPORTANT"
    2 = "2 HAVING CHOICES MORE IMPORTANT"
    3 = "3 BOTH IMPORTANT/CANT CHOOSE/DONT KNOW"
   -1= "-1 Inapplicable"
   -7= "-7 RF"
   -8= "-8 DK"
   -9= "-9 Missing"  ;

  VALUE S000170W
    1 = "1 HAVING CHOICES MORE IMPORTANT"
    2 = "2 SOCIALIZING MORE IMPORTANT"
    3 = "3 BOTH IMPORTANT/CANT CHOOSE/DONT KNOW"
   -1= "-1 Inapplicable"
   -7= "-7 RF"
   -8= "-8 DK"
   -9= "-9 Missing"  ;

  VALUE S000171W
    1 = "1 PRIVACY MORE IMPORTANT"
    2 = "2 HAVING CHOICES MORE IMPORTANT"
    3 = "3 BOTH IMPORTANT/CANT CHOOSE/DONT KNOW"
    -1= "-1 Inapplicable"
   -7= "-7 RF"
   -8= "-8 DK"
   -9= "-9 Missing" ;

  VALUE S000172W
    1 = "1 HAVING CHOICES MORE IMPORTANT"
    2 = "2 PRIVACY MORE IMPORTANT"
    3 = "3 BOTH IMPORTANT/CANT CHOOSE/DONT KNOW"
    -1= "-1 Inapplicable"
   -7= "-7 RF"
   -8= "-8 DK"
   -9= "-9 Missing" ;

  VALUE S000173W
    1 = "1 SOCIALIZING MORE IMPORTANT"
    2 = "2 BEING SAFE MORE IMPORTANT"
    3 = "3 BOTH IMPORTANT/CANT CHOOSE/DONT KNOW"
   -1= "-1 Inapplicable"
   -7= "-7 RF"
   -8= "-8 DK"
   -9= "-9 Missing"  ;

  VALUE S000174W
    1 = "1 BEING SAFE MORE IMPORTANT"
    2 = "2 SOCIALIZING MORE IMPORTANT"
    3 = "3 BOTH IMPORTANT/CANT CHOOSE/DONT KNOW"
    -1= "-1 Inapplicable"
   -7= "-7 RF"
   -8= "-8 DK"
   -9= "-9 Missing" ;

  VALUE S000175W
    1 = "1 LESS THAN 1 HOUR"
    2 = "2 MORE THAN 1 HOUR"
    3 = "3 ABOUT 1 HOUR"
   -1= "-1 Inapplicable"
   -7= "-7 RF"
   -8= "-8 DK"
   -9= "-9 Missing"  ;

  VALUE S000176W
    1 = "1 LESS THAN 15 MINUTES"
    2 = "2 15 MINUTES"
    3 = "3 BETWEEN 15 AND 30 MINUTES"
    4 = "4 30 MINUTES"
    5 = "5 BETWEEN 30 AND 45 MINUTES"
    6 = "6 45 MINUTES"
    7 = "7 BETWEEN 45 AND 60 MINUTES"
    -1= "-1 Inapplicable"
   -7= "-7 RF"
   -8= "-8 DK"
   -9= "-9 Missing" ;

  VALUE S000177W
    1 = "1 ABOUT 1  HOURS"
    2 = "2 ABOUT 2 HOURS"
    3 = "3 ABOUT 3 HOURS"
    4 = "4 ABOUT 4 HOURS"
    5 = "5 ABOUT 5 HOURS"
    6 = "6 6 OR MORE HOURS"
   -1= "-1 Inapplicable"
   -7= "-7 RF"
   -8= "-8 DK"
   -9= "-9 Missing" ;

     VALUE W600001W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 STRONGLY AGREE"
    2 = "2 AGREE"
    3 = "3 DISAGREE" 
	4 = "4 STRONGLY DISAGREE";
     VALUE W600002W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    0 = "0 NONE"
    1 = "1 1-2"
    2 = "2 3-5"
    3 = "3 6-10"
    4 = "4 11-15"
    5 = "5 16-20"
    6 = "6 MORE THAN 20";
     VALUE W600003W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 A (picture showing 4 pills)"
    2 = "2 B (picture showing 8 pills)"
    3 = "3 C (picture showing 12 pills)"
    4 = "4 D (picture showing 16 pills)"
    5 = "5 E (picture showing 20 pills)"
    6 = "6 F (picture showing 24 pills)";

	  VALUE YNF
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 Yes"
    2 = "2 No";
	  VALUE FQ6DLOCA
	1 = "1 Independent Living"
    2 = "2 Assisted Living"
    3 = "3 Special Care Unit"
    4 = "4 Nursing home"
	-8 = "-8 Not reported"
	-1 = "-1 Inapplicable";
	   VALUE R6DRES1A
    1 = '1 Community'
    2 = '2 Residential Care'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';
			VALUE SP30023W
             -7 = '-7 RF'
             -8 = '-8 DK'
             -1 = '-1 Inapplicable'
             -9 = '-9 Missing'
              1 = "1 Building has one floor"
              2 = "2 Building has multiple floors"   ;
			VALUE RE5BLDG
             -7 = '-7 RF'
             -8 = '-8 DK'
             -1 = '-1 Inapplicable'
             -9 = '-9 Missing'
              1 = "1 Building has one floor"
              2 = "2 Building has multiple floors"   ;
	 VALUE WORDRECC
        -1 = '-1 Inapplicable'
        -2 = '-2 Proxy says cannot ask SP'
        -3 = '-3 Proxy says can ask SP but SP unable to answer'
        -7 = '-7 SP refused activity'
        -9 = '-9 Missing';
	    VALUE OLDMTHS
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';
	    VALUE MONTHS
    -7 = '-7 RF'
    -8 = '-8 DK'
    -1 = '-1 Inapplicable'
    -9 = '-9 Missing';
			VALUE  FLAGS
            -1 = "-1 Inapplicable"
			-3 = "-3 Not asked of new sample"
             0 = "0 No current SP interview"
             1 = "1 No SP interview last round"
             2 = "2 Died and month death missing"
             3 = "3 Died <=1 month after last interview"
             4 = "4 Died 12-13 months after last interview"
             7 = "7 Skipped 1 or more help questions" ;
    VALUE DMDEVUSE
     0   = '0 none or less than 1 year'
     997 = '997 since birth'
     -7  = '-7 RF'
     -8  = '-8 DK'
     -1  = '-1 Inapplicable '
     -2 = '-2 Not asked of continuing sample'
    -9  = '-9 Missing';
    VALUE SPPB_MISSING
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
  VALUE W700BC2W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Ineligible'
   -9 = '-9 Missing'
    1 = "1 Eligible and consented"
    2 = "2 Eligible and did not consent"
    3 = "3 Ineligible, proxy respondent";
	Value LMLHELPR
	1 = '1 Yes'
	2 = '2 No'
	-8 = '-8 DK'
	-7 = '-7 RF'
	-2 = '-2 Helper is relative'
	-1 = '-1 Inapplicable';
  VALUE W000RUCC
	   -1 = '-1 Inapplicable'	
		1 = '1 Metro - Counties in metro areas of 1 million population or more'
		2 = '2 Metro - Counties in metro areas of 250,000 to 1 million population'
		3 = '3 Metro - Counties in metro areas of fewer than 250,000 population'
		4 = '4 Nonmetro - Urban population of 20,000 or more, adjacent to a metro area'  
		5 = '5 Nonmetro - Urban population of 20,000 or more, not adjacent to a metro area'  
		6 = '6 Nonmetro - Urban population of 2,500 to 19,999, adjacent to a metro area'
		7 = '7 Nonmetro - Urban population of 2,500 to 19,999, not adjacent to a metro area'
		8 = '8 Nonmetro - Completely rural or less than 2,500 urban population';

   VALUE W00metro
	   -1 = '-1 Inapplicable'	
		1 = '1 Metropolitan'
		2 = '2 Non-metropolitan';

   VALUE W0pt1mod
	   -1 = '-1 Inapplicable'	
	   -9 = '-9 Missing '
		1 = '1 Part 1 conducted in person'
		2 = '2 Part 1 conducted on phone';

   VALUE Wpt2stat
	   -1 = '-1 Inapplicable'	
		1 = '1 Eligible and completed'
		2 = '2 Eligible and missing';

   VALUE W0intrl
	   -1 = '-1 Inapplicable'	
	   -9 = '-9 Missing '
		1 = '1 Same day'
		2 = '2 1 day apart'
		3 = '3 2-6 days apart'
		4 = '4 7 or more days apart'
		5 = '5 No part 2 interview';

  VALUE W000427W
	   -1 = "-1 Inapplicable"	
	   -7 = "-7 RF"
	   -8 = "-8 DK"
	   -9 = "-9 Missing"
    1 = "1 YES, DEFINITELY"
    2 = "2 YES, POSSIBLY"
    3 = "3 NO"  ;

  VALUE W000428W
	   -1 = "-1 Inapplicable"	
	   -7 = "-7 RF"
	   -8 = "-8 DK"
	   -9 = "-9 Missing"
    1 = "1 MILD"
    2 = "2 MODERATE"
    3 = "3 SEVERE"
    4 = "4 VERY SEVERE"  ;

  VALUE W000429W
	   -1 = "-1 Inapplicable"	
	   -7 = "-7 RF"
	   -8 = "-8 DK"
	   -9 = "-9 Missing"
    1 = "1 LESS THAN A WEEK"
    2 = "2 1 - 2 WEEKS"
    3 = "3 3 - 4 WEEKS"
    4 = "4 1 - 2 MONTHS"
    5 = "5 MORE THAN 2 MONTHS"  ;

  VALUE W000487W
	   -1 = "-1 Inapplicable"	
	   -7 = "-7 RF"
	   -8 = "-8 DK"
	   -9 = "-9 Missing"
    1 = "1 ONLY IN PERSON"
    2 = "2 ONLY ONLINE"
    3 = "3 IT VARIED / BOTH WAYS"  ;

  VALUE W000488W
	   -1 = "-1 Inapplicable"	
	   -7 = "-7 RF"
	   -8 = "-8 DK"
	   -9 = "-9 Missing"
    1 = "1 ONLY IN PERSON"
    2 = "2 ONLY ONLINE"
    3 = "3 IT VARIED / BOTH WAYS"  ;

  VALUE W110001W
	   -1 = "-1 Inapplicable"	
	   -7 = "-7 RF"
	   -8 = "-8 DK"
	   -9 = "-9 Missing"
    28 = "28 No correct entries" ;
  VALUE W110002W
    1 = "1 CONTINUE TO ACTIVITY"
    7 = "7 REFUSE ACTIVITY"
	   -1 = "-1 Inapplicable"	
	   -7 = "-7 RF"
	   -8 = "-8 DK"
	   -9 = "-9 Missing" ;
  VALUE W110003W
    1 = "1 ATTEMPTED"
    2 = "2 NOT ATTEMPTED"
	   -1 = "-1 Inapplicable"	
	   -7 = "-7 RF"
	   -8 = "-8 DK"
	   -9 = "-9 Missing" ;
  VALUE W110004W
    1 = "1 Eligible and complete"
	2 = "2 Eligible and refused"
	3 = "3 Eligible and no usable data"
	4 = "4 Eligible and no Part 2 interview"
	5 = "5 Eligible and no watch receipted"
	6 = "6 Ineligible, deceased"
	7 = "7 Ineligible, no SP interview"
	   -1 = "-1 Inapplicable"	
	   -7 = "-7 RF"
	   -8 = "-8 DK"
	   -9 = "-9 Missing" ;
  VALUE W110005W
    1 = "1 Sunday"
	2 = "2 Monday"
	3 = "3 Tuesday"
	4 = "4 Wednesday"
	5 = "5 Thursday"
	6 = "6 Friday"
	7 = "7 Saturday"
	   -1 = "-1 Inapplicable"	
	   -7 = "-7 RF"
	   -8 = "-8 DK"
	   -9 = "-9 Missing" ;
  VALUE W110194W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $40,000"
    2 = "2 $40,000 TO LESS THAN $59,000"
    3 = "3 $59,000 TO LESS THAN $91,000"
    4 = "4 $91,000 TO LESS THAN $145,000"
    5 = "5 $145,000 OR MORE"  ;
  VALUE W110195W
   -7 = '-7 RF'
   -8 = '-8 DK'
   -1 = '-1 Inapplicable'
   -9 = '-9 Missing'
    1 = "1 LESS THAN $16,000"
    2 = "2 $16,000 TO LESS THAN $28,000"
    3 = "3 $28,000 TO LESS THAN $43,000"
    4 = "4 $43,000 TO LESS THAN $84,000"
    5 = "5 $84,000 OR MORE" ;
  VALUE ACT_BK_A
   -1 = '-1 Inapplicable'
   -7 = '-7 RF'
   -8 = '-8 DK'
   -9 = '-9 Missing'
    1 = "1 SP ATTEMPTED"
    2 = "2 SP DID NOT ATTEMPT" ;
  VALUE ACT_BK_B
   -1 = '-1 Inapplicable'
   -7 = '-7 RF'
   -8 = '-8 DK'
   -9 = '-9 Missing'
    1 = "1 SP Has hearing aid for one ear"
    2 = "2 SP Has hearing aid for both ears"
    3 = "3 SP Has cochlear implant" ;
  VALUE ACT_BK_C
   -1 = '-1 Inapplicable'
   -7 = '-7 RF'
   -8 = '-8 DK'
   -9 = '-9 Missing'
    1 = "1 Right"
    2 = "2 Left" 
    3 = "3 Same" ;
  VALUE ACT_BK_D
   -1 = '-1 Inapplicable'
   -7 = '-7 RF'
   -8 = '-8 DK'
   -9 = '-9 Missing'
    0 = "0 Pass"
    1 = "1 Fail" ;
VALUE ACT_BK_E
   -1 = '-1 Inapplicable'
   -7 = '-7 RF'
   -8 = '-8 DK'
   -9 = '-9 Missing'
    1 = "1 CONTINUE TO ACTIVITY"
    7 = "7 REFUSE ACTIVITY";
VALUE ACT_BK_F
   -1 = '-1 Inapplicable'
   -7 = '-7 RF'
   -8 = '-8 DK'
   -9 = '-9 Missing'
	1 = '1 Deceased, original nursing home'
	2 = '2 No SP interview'
	3 = '3 No Part 2 SP interview'
	4 = '4 SP refused or did not attempt Cogstate battery'
	5 = '5 No Cogstate data, other'
	6 = '6 Not missing';
VALUE ACT_BK_G
   -1 = '-1 Inapplicable'
   -7 = '-7 RF'
   -8 = '-8 DK'
   -9 = '-9 Missing'
	1 = '1 Deceased, original nursing home'
	2 = '2 No SP interview'
	3 = '3 No Part 2 SP interview'
	4 = '4 SP did not attempt hearing activity'
	5 = '5 No shoebox data, other'
	6 = '6 Not missing';
VALUE ACT_BK_H
   -1 = '-1 Inapplicable'
   -7 = '-7 RF'
   -8 = '-8 DK'
   -9 = '-9 Missing'
	1 = '1 Deceased, original nursing home'
	2 = '2 No SP interview'
	3 = '3 No Part 2 SP interview'
	4 = '4 SP did not attempt any vision activities'
	5 = '5 No booklet, this activity not attempted, other'
	6 = '6 Not missing';
VALUE ACT_BK_J
   -1 = '-1 Inapplicable'
   -7 = '-7 RF'
   -8 = '-8 DK'
   -9 = '-9 Missing'
	1 = '1 Deceased, original nursing home'
	2 = '2 No SP interview'
	3 = '3 No Part 2 SP interview'
	4 = '4 SP did not attempt any vision activities'
	5 = '5 No booklet, this activity not attempted, distance to calculate missing, other'
	6 = '6 Not missing';
run;
	
