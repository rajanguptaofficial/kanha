import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class KanhaDBHelper {
  static final KanhaDBHelper instance = KanhaDBHelper._internal();
  static Database? _database;

  KanhaDBHelper._internal();

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'kanha.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    ///bmc master

    await db.execute('''
  CREATE TABLE IF NOT EXISTS bmcMaster (
    cntCode INTEGER,
    mccCode INTEGER,
    cntName TEXT,
    comapnyCode INTEGER,
    cntDocks INTEGER,
    contactNo TEXT,
    add1 TEXT,
    pinCode INTEGER,
    city TEXT,
    state TEXT,
    country TEXT,
    isBowl INTEGER,
    cId INTEGER,
    cDate TEXT,
    mId INTEGER,
    mDate TEXT,
    isUpload INTEGER,
    countryCode INTEGER,
    stateCode INTEGER,
    is_Active INTEGER,
    hamletId INTEGER,
    villageId INTEGER,
    subDistrictId INTEGER,
    districtId INTEGER,
    mccId INTEGER,
    plantId INTEGER,
    otherCode INTEGER,
    isDownload INTEGER,
    downloadDatetime TEXT,
    is_route_Arrival_required INTEGER
  )
''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS memberMaster (
        firstName TEXT,
        otherCode TEXT,
        socCode INTEGER,
        code TEXT,
        mppName TEXT,
        status INTEGER,
        effectiveDate TEXT,
        socCode1 INTEGER,
        routeCode TEXT,
        rtName TEXT,
        rtcCode TEXT,
        bmccode TEXT,
        bmcname TEXT,
        mccCode TEXT,
        mccName TEXT,
        plantCode TEXT,
        plantName TEXT,
        companyCode INTEGER,
        companyName TEXT,
        effectiveDate1 TEXT,
        add1 TEXT,
        cntDocks INTEGER
      )
    ''');

    ///mpp master

    await db.execute('''
  CREATE TABLE IF NOT EXISTS mppMaster (
    socCode INTEGER,
    socName TEXT,
    socName2 TEXT,
    soccodetxt TEXT,
    companyCode INTEGER,
    rtCode INTEGER,
    sapRtCode INTEGER,
    fsCode TEXT,
    tlkCode TEXT,
    cId INTEGER,
    cDate TEXT,
    mId INTEGER,
    mDate TEXT,
    sadacan TEXT,
    isUpload INTEGER,
    cntCode INTEGER,
    mobileno TEXT,
    isDemo INTEGER,
    isLive INTEGER,
    installtionDate TEXT,
    startDate TEXT,
    endDate TEXT,
    bankCode TEXT,
    accountNo TEXT,
    adharNo TEXT,
    agentName TEXT,
    sapPlantCode TEXT,
    dstCode INTEGER,
    subDistrictId INTEGER,
    villageId INTEGER,
    hamletId INTEGER,
    countryId INTEGER,
    stateId INTEGER,
    bankBranchName TEXT,
    ifsc TEXT,
    accountName TEXT,
    exCodeofTahsilCode TEXT,
    contactPerson TEXT,
    contactNo TEXT,
    panNo TEXT,
    securityAmount REAL,
    paymentMode TEXT,
    referenceNo TEXT,
    aggrementNo TEXT,
    aggerementExpiryDate TEXT,
    securityChequeNo_1LakhRs TEXT,
    securityChequeNo_100Rs TEXT,
    otherCode TEXT,
    isdownload INTEGER,
    downloadDatetime TEXT,
    isActive INTEGER,
    effectiveDate TEXT,
    effectiveShift TEXT,
    isbmc INTEGER
  )
''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS ratesCheckMaster (
        fat REAL,
        snf REAL,
        rtpl REAL,
        cattletype TEXT,
        effectivedate TEXT,
        effectiveshift TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS rateMaster (
        rateCode INTEGER,
        otherCode TEXT,
        description TEXT,
        effectiveDate TEXT,
        effectiveShift TEXT,
        cId INTEGER
      )
    ''');

    await db.execute('''
  CREATE TABLE IF NOT EXISTS ruteMaster (
    effCode INTEGER,
    rtCode INTEGER,
    rtName TEXT,
    sapCode INTEGER,
    rtcCode INTEGER,
    rtSchTimeM TEXT,
    rtSchTimeE TEXT,
    rtKMM REAL,
    rtKME REAL,
    rtMixMilk INTEGER,
    vihicalNo INTEGER,
    fieldOfficer INTEGER,
    companyCode INTEGER,
    cntCode INTEGER,
    cId INTEGER,
    cDate TEXT,
    mId INTEGER,
    mDate TEXT,
    isUpload INTEGER,
    otherCode INTEGER,
    isdownload INTEGER,
    downloadDatetime TEXT
  )
''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS memberCollection (
        farmer_collection_main_id INTEGER NULL, 
        collection_date TEXT NULL,   
        shift_code INTEGER NULL,  
        mpp_code TEXT NULL,
        member_code TEXT NULL,
        member_name TEXT NULL,
        milk_type_code INTEGER NULL,
        milk_quality_type_code INTEGER NULL,
        sample_no INTEGER NULL,
        fat REAL NOT NULL,
        snf REAL NOT NULL,
        clr REAL NULL,
        rate REAL NULL,
        amount REAL NULL,
        qty REAL NOT NULL,
        is_qty_auto BOOLEAN NULL,
        is_quality_auto BOOLEAN NULL,
        quality_sample_time TEXT NULL,
        is_sync BOOLEAN NULL,
        collectionType TEXT NULL,
        can INTEGER NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS bmcCollection (
        rawId INTEGER PRIMARY KEY AUTOINCREMENT, 
        dumpDate TEXT,
        shift TEXT,
        sampleId INTEGER,
        rtCode INTEGER,
        soccode INTEGER,
        socname TEXT,
        type TEXT,
        grade TEXT,
        weight REAL,
        weightltr REAL,
        rCans INTEGER,
        aCans INTEGER,
        fat REAL,
        lr REAL,
        snf REAL,
        rate REAL NULL,
        amount REAL NULL,
        dockNo INTEGER,
        dumpTime TEXT,
        testTime TEXT,
        dId INTEGER,
        dDate TEXT,
        lId INTEGER,
        lDate TEXT,
        ismanuallab INTEGER,
        ismanualwt INTEGER,
        lId1 INTEGER,
        isUpload INTEGER,
        cntcode INTEGER,
        collectionCode INTEGER,
        companyCode INTEGER,
        dockPublicIp TEXT,
        labPublicIp TEXT,
        insertMode TEXT,
        mppOtherCode TEXT,
        isReadyToSync INTEGER,
        isTested INTEGER,
        collectionType TEXT
      )
    ''');

    await db.execute('''
  CREATE TABLE IF NOT EXISTS truckArrival (
    rtcode INTEGER NULL,
    dumpDate TEXT NULL,
    shift TEXT NULL,
    sampleId INTEGER,
    arrivalTime TEXT NULL,
    truckNo TEXT NULL,
    schTime TEXT NULL,
    arrivalDelay INTEGER NULL,
    arrivalDelayTxt TEXT NULL,
    arrivalTimeTxt TEXT NULL,
    schTimeTxt TEXT NULL,
    companyCode INTEGER NULL,
    cId INTEGER NULL,
    cDate TEXT NULL,
    mId TEXT NULL,
    mDate TEXT NULL,
    isUpload INTEGER NULL,
    cntCode INTEGER NULL,
    collectionCode INTEGER NULL,
    insertMode TEXT NULL,
    autoId INTEGER NULL
  )
''');
  }

  Future<List<String>> getTables(Database db) async {
    List<Map<String, dynamic>> result =
        await db.rawQuery("SELECT name FROM sqlite_master WHERE type='table'");
    print(result.map((row) => row['name'] as String).toList());
    return result.map((row) => row['name'] as String).toList();
  }
}
