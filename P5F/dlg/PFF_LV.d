
BEGIN PFF_LV

//IF ~
//		Global("p5f_test","GLOBAL",1)~ THEN BEGIN test
// SAY @11
//  IF ~~ THEN DO ~ChangeAIScript("p5f_ab",OVERRIDE)
//				 SetGlobal("p5f_test","GLOBAL",2)~ GOTO clear
//END

IF ~
	Global("p5f_init","GLOBAL",1)~ 0
  SAY @11
  IF ~~ THEN DO ~ChangeAIScript("p5f_ab",OVERRIDE)
				 SetGlobal("p5f_init","GLOBAL",-1)~ 
  EXIT
END

//升级选取法术

//IF ~
//	Global("p5f_spell","GLOBAL",1)
//	Level(Myself,1)~ THEN BEGIN 1			// Level 1
// SAY @100
//  IF ~~ THEN DO ~Actionoverride(Myself,AddSpecialAbility("SPPR102"))~ REPLY @101 GOTO finish
//  IF ~~ THEN DO ~Actionoverride(Myself,AddSpecialAbility("SPPR111"))~ REPLY @102 GOTO finish
//END

//IF ~	
//    Global("p5f_spell","GLOBAL",1)
//	Level(Myself,3)~ 3
//  SAY @100
//  IF ~~ THEN DO ~Actionoverride(Myself,AddSpecialAbility("SPPR206"))~ REPLY @103 GOTO finish
//  IF ~~ THEN DO ~Actionoverride(Myself,AddSpecialAbility("SPPR210"))~ REPLY @104 GOTO finish
//END

IF ~~ finish 
  SAY @10
  IF ~~ THEN DO~SetGlobal("p5f_spell","GLOBAL",0)~
  EXIT
END  

//第一次祈祷

IF ~Global("p5f_sfpray","GLOBAL",1)
	Global("p5fpray1","GLOBAL",0)~ sfpray1
  SAY @20 = @21 = @22 = @23
  IF ~~ THEN REPLY @24 GOTO sfpray2	
END

IF ~~ sfpray2
  SAY @25
  IF ~~ THEN DO ~SetGlobal("p5fpray1","GLOBAL",-1) SetGlobal("p5f_sfpray","GLOBAL",0)~	
  EXIT
END

//*****星火祈祷******
//1.燃烬祈唤 2.符文火球构筑 （3.探秘，等级属性相关） 4.退出

IF ~Global("p5f_sfpray","GLOBAL",1)
	!Global("p5fpray1","GLOBAL",0)~ sfpray
  SAY @0
  IF ~~ THEN REPLY @1 GOTO praysp	
  IF ~~ THEN REPLY @2 GOTO startRFB
  IF ~~ THEN REPLY @3 GOTO close	
END

IF ~~ close
  SAY @4
  IF ~~ THEN DO~SetGlobal("p5f_sfpray","GLOBAL",0)~
  EXIT
END 

//******************
//*****燃烬祈唤*****
//******************
//p5f_paryct+1代表第几次选择法术的参数，通过p5f_ab来控制每级的具体值
//要考虑如BG2开始的情况，直接高等级开始，要能够顺利获取之前等级的祈唤，考虑检测等级不小于特定等级，然后配合计数的变量，坏处是如果想要增减祈唤法术数目会牵一发而动全身
//经过测试，每次选取法术必须要退出，如果连续选择多次，只有最后1次才给予法术
IF ~~ praysp
  SAY @51
  IF ~!LevelLT(Myself,1) 
	  GLOBAL("p5f_prct","GLOBAL",0)~
      THEN REPLY @52 GOTO praylv1
  IF ~!LevelLT(Myself,2) 
	  GLOBAL("p5f_prct","GLOBAL",1)~
      THEN REPLY @52 GOTO praylv1
  IF ~!LevelLT(Myself,3)
	  GLOBAL("p5f_prct","GLOBAL",2)~
      THEN REPLY @52 GOTO praylv2
  IF ~!LevelLT(Myself,3) 
	  GLOBAL("p5f_prct","GLOBAL",3)~
      THEN REPLY @52 GOTO praylv1a
  IF ~!LevelLT(Myself,4)
	  GLOBAL("p5f_prct","GLOBAL",4)~
      THEN REPLY @52 GOTO praylv2
  IF ~!LevelLT(Myself,4) 
	  GLOBAL("p5f_prct","GLOBAL",5)~
      THEN REPLY @52 GOTO praylv1
  IF ~!LevelLT(Myself,5) 
	  GLOBAL("p5f_prct","GLOBAL",6)~
      THEN REPLY @52 GOTO praylv3
  IF ~!LevelLT(Myself,5) 
	  GLOBAL("p5f_prct","GLOBAL",7)~
      THEN REPLY @52 GOTO praylv2a
  IF ~!LevelLT(Myself,6) 
	  GLOBAL("p5f_prct","GLOBAL",8)~
      THEN REPLY @52 GOTO praylv3
  IF ~!LevelLT(Myself,6) 
	  GLOBAL("p5f_prct","GLOBAL",9)~
      THEN REPLY @52 GOTO praylv2
  IF ~!LevelLT(Myself,6) 
	  GLOBAL("p5f_prct","GLOBAL",10)~
      THEN REPLY @52 GOTO praylv1a
  IF ~!LevelLT(Myself,6) 
	  GLOBAL("p5f_prct","GLOBAL",11)~
      THEN REPLY @52 GOTO praylv1
  IF ~!LevelLT(Myself,7) 
	  GLOBAL("p5f_prct","GLOBAL",12)~
      THEN REPLY @52 GOTO praylv4
  IF ~!LevelLT(Myself,7) 
	  GLOBAL("p5f_prct","GLOBAL",13)~
      THEN REPLY @52 GOTO praylv3a
  IF ~!LevelLT(Myself,8) 
	  GLOBAL("p5f_prct","GLOBAL",14)~
      THEN REPLY @52 GOTO praylv4
  IF ~!LevelLT(Myself,8) 
	  GLOBAL("p5f_prct","GLOBAL",15)~
      THEN REPLY @52 GOTO praylv3
  IF ~!LevelLT(Myself,8) 
	  GLOBAL("p5f_prct","GLOBAL",16)~
      THEN REPLY @52 GOTO praylv2a	  
  IF ~!LevelLT(Myself,8) 
	  GLOBAL("p5f_prct","GLOBAL",17)~
      THEN REPLY @52 GOTO praylv2
  IF ~!LevelLT(Myself,9) 
	  GLOBAL("p5f_prct","GLOBAL",18)~
      THEN REPLY @52 GOTO praylv5
  IF ~!LevelLT(Myself,9) 
	  GLOBAL("p5f_prct","GLOBAL",19)~
      THEN REPLY @52 GOTO praylv4a
  IF ~!LevelLT(Myself,9) 
	  GLOBAL("p5f_prct","GLOBAL",20)~
      THEN REPLY @52 GOTO praylv1
  IF ~!LevelLT(Myself,10) 
	  GLOBAL("p5f_prct","GLOBAL",21)~
      THEN REPLY @52 GOTO praylv5
  IF ~!LevelLT(Myself,10) 
	  GLOBAL("p5f_prct","GLOBAL",22)~
      THEN REPLY @52 GOTO praylv4
  IF ~!LevelLT(Myself,10) 
	  GLOBAL("p5f_prct","GLOBAL",23)~
      THEN REPLY @52 GOTO praylv3a
  IF ~!LevelLT(Myself,10) 
	  GLOBAL("p5f_prct","GLOBAL",24)~
      THEN REPLY @52 GOTO praylv3	  
  IF ~!LevelLT(Myself,11) 
	  GLOBAL("p5f_prct","GLOBAL",25)~
      THEN REPLY @52 GOTO praylv6	  
  IF ~!LevelLT(Myself,11) 
	  GLOBAL("p5f_prct","GLOBAL",26)~
      THEN REPLY @52 GOTO praylv5a	  
  IF ~!LevelLT(Myself,11) 
	  GLOBAL("p5f_prct","GLOBAL",27)~
      THEN REPLY @52 GOTO praylv2
  IF ~!LevelLT(Myself,12) 
	  GLOBAL("p5f_prct","GLOBAL",28)~
      THEN REPLY @52 GOTO praylv6	  
  IF ~!LevelLT(Myself,12) 
	  GLOBAL("p5f_prct","GLOBAL",29)~
      THEN REPLY @52 GOTO praylv5
  IF ~!LevelLT(Myself,12) 
	  GLOBAL("p5f_prct","GLOBAL",30)~
      THEN REPLY @52 GOTO praylv4
  IF ~!LevelLT(Myself,12) 
	  GLOBAL("p5f_prct","GLOBAL",31)~
      THEN REPLY @52 GOTO praylv1
  IF ~!LevelLT(Myself,13) 
	  GLOBAL("p5f_prct","GLOBAL",32)~
      THEN REPLY @52 GOTO praylv4a
  IF ~!LevelLT(Myself,13) 
	  GLOBAL("p5f_prct","GLOBAL",33)~
      THEN REPLY @52 GOTO praylv3	  
  IF ~!LevelLT(Myself,14) 
	  GLOBAL("p5f_prct","GLOBAL",34)~
      THEN REPLY @52 GOTO praylv7
  IF ~!LevelLT(Myself,14) 
	  GLOBAL("p5f_prct","GLOBAL",35)~
      THEN REPLY @52 GOTO praylv6a
  IF ~!LevelLT(Myself,14) 
	  GLOBAL("p5f_prct","GLOBAL",36)~
      THEN REPLY @52 GOTO praylv6
  IF ~!LevelLT(Myself,14) 
	  GLOBAL("p5f_prct","GLOBAL",37)~
      THEN REPLY @52 GOTO praylv5	  
  IF ~!LevelLT(Myself,14) 
	  GLOBAL("p5f_prct","GLOBAL",38)~
      THEN REPLY @52 GOTO praylv2	  
  IF ~!LevelLT(Myself,15) 
	  GLOBAL("p5f_prct","GLOBAL",39)~
      THEN REPLY @52 GOTO praylv7
  IF ~!LevelLT(Myself,15) 
	  GLOBAL("p5f_prct","GLOBAL",40)~
      THEN REPLY @52 GOTO praylv5a
  IF ~!LevelLT(Myself,15) 
	  GLOBAL("p5f_prct","GLOBAL",41)~
      THEN REPLY @52 GOTO praylv4
  IF ~!LevelLT(Myself,16) 
	  GLOBAL("p5f_prct","GLOBAL",42)~
      THEN REPLY @52 GOTO praylv8
  IF ~!LevelLT(Myself,16) 
	  GLOBAL("p5f_prct","GLOBAL",43)~
      THEN REPLY @52 GOTO praylv7a	  
  IF ~!LevelLT(Myself,16) 
	  GLOBAL("p5f_prct","GLOBAL",44)~
      THEN REPLY @52 GOTO praylv6	  
  IF ~!LevelLT(Myself,16) 
	  GLOBAL("p5f_prct","GLOBAL",45)~
      THEN REPLY @52 GOTO praylv3
  IF ~!LevelLT(Myself,17) 
	  GLOBAL("p5f_prct","GLOBAL",46)~
      THEN REPLY @52 GOTO praylv7	  
  IF ~!LevelLT(Myself,17) 
	  GLOBAL("p5f_prct","GLOBAL",47)~
      THEN REPLY @52 GOTO praylv5	
  IF ~!LevelLT(Myself,17) 
	  GLOBAL("p5f_prct","GLOBAL",48)~
      THEN REPLY @52 GOTO praylv2
  IF ~!LevelLT(Myself,18) 
	  GLOBAL("p5f_prct","GLOBAL",49)~
      THEN REPLY @52 GOTO praylv9	  
  IF ~!LevelLT(Myself,18) 
	  GLOBAL("p5f_prct","GLOBAL",50)~
      THEN REPLY @52 GOTO praylv8	  
  IF ~!LevelLT(Myself,18) 
	  GLOBAL("p5f_prct","GLOBAL",51)~
      THEN REPLY @52 GOTO praylv6a
  IF ~!LevelLT(Myself,18) 
	  GLOBAL("p5f_prct","GLOBAL",52)~
      THEN REPLY @52 GOTO praylv4
  IF ~!LevelLT(Myself,19) 
	  GLOBAL("p5f_prct","GLOBAL",53)~
      THEN REPLY @52 GOTO praylv7	  
  IF ~!LevelLT(Myself,19) 
	  GLOBAL("p5f_prct","GLOBAL",54)~
      THEN REPLY @52 GOTO praylv6
  IF ~!LevelLT(Myself,20) 
	  GLOBAL("p5f_prct","GLOBAL",55)~
      THEN REPLY @52 GOTO praylv9
  IF ~!LevelLT(Myself,20) 
	  GLOBAL("p5f_prct","GLOBAL",56)~
      THEN REPLY @52 GOTO praylv8a	  
  IF ~!LevelLT(Myself,20) 
	  GLOBAL("p5f_prct","GLOBAL",57)~
      THEN REPLY @52 GOTO praylv7a
  IF ~!LevelLT(Myself,20) 
	  GLOBAL("p5f_prct","GLOBAL",58)~
      THEN REPLY @52 GOTO praylv5
  IF ~!LevelLT(Myself,21) 
	  GLOBAL("p5f_prct","GLOBAL",59)~
      THEN REPLY @52 GOTO praylv8
  IF ~!LevelLT(Myself,22) 
	  GLOBAL("p5f_prct","GLOBAL",60)~
      THEN REPLY @52 GOTO praylv9a	  	  
  IF ~!LevelLT(Myself,22) 
	  GLOBAL("p5f_prct","GLOBAL",61)~
      THEN REPLY @52 GOTO praylv7	
  IF ~!LevelLT(Myself,22) 
	  GLOBAL("p5f_prct","GLOBAL",62)~
      THEN REPLY @52 GOTO praylv6
  IF ~!LevelLT(Myself,23) 
	  GLOBAL("p5f_prct","GLOBAL",63)~
      THEN REPLY @52 GOTO praylv9	
  IF ~!LevelLT(Myself,24) 
	  GLOBAL("p5f_prct","GLOBAL",64)~
      THEN REPLY @52 GOTO praylv8	  
	  
  IF ~~ THEN REPLY @53 GOTO close 		
END



//---------------------------
//---------符文火球----------
//---------------------------

//A秘术火球1/4/7/10/13/16/19/22
// 可用次数1/2/3/04/05/06/07/08
//R符文火球3/8/13/18-1/2/3/4
//每次使用符文火球，秘术火球已用次数+1

//1.进行符文构筑 2.查看符文及相应效果 3.重置符文火球 4.退出
//A=秘术火球已用次数 R=符文火球已用次数 C=符文火球剩余次数

IF ~~ startRFB
  SAY @1000 
  IF ~Level(Myself,3)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",0)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @901 GOTO rune		//LV3 A=0 R=0 C=1
  IF ~!LevelLT(Myself,4)
      LevelLT(Myself,7)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",2)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @901  GOTO rune		//LV4-6 A<2 R=0 C=1
  IF ~Level(Myself,7)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",3)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @901 GOTO rune		//LV7 A<3 R=0 C=1
  IF ~!LevelLT(Myself,8)
      LevelLT(Myself,10)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",2)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @902 GOTO rune	//LV8-9 A<2 R=0 C=2
  IF ~!LevelLT(Myself,8)
      LevelLT(Myself,10)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",2)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @901  GOTO rune	//LV8-9 A=2 R=0 C=1
  IF ~!LevelLT(Myself,8)
      LevelLT(Myself,10)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",3)
	  Global("p5frfb","GLOBAL",1)~ THEN REPLY @901  GOTO rune	//LV8-9 A<3 R=1 C=1
  IF ~!LevelLT(Myself,10)
      LevelLT(Myself,13)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",3)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @902  GOTO rune	//LV10-12 A<3 R=0 C=2
  IF ~!LevelLT(Myself,10)
      LevelLT(Myself,13)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",3)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @901  GOTO rune	//LV10-12 A=3 R=0 C=1
  IF ~!LevelLT(Myself,10)
      LevelLT(Myself,13)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",4)
	  Global("p5frfb","GLOBAL",1)~ THEN REPLY @901  GOTO rune	//LV10-12 A<4 R<=1 C=1	  
  IF ~!LevelLT(Myself,13)
      LevelLT(Myself,16)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",3)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @903  GOTO rune	//LV13-15 A<3 R=0 C=3
  IF ~!LevelLT(Myself,13)
      LevelLT(Myself,16)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",3)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @902  GOTO rune	//LV13-15 A=3 R=0 C=2
  IF ~!LevelLT(Myself,13)
      LevelLT(Myself,16)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",4)
	  Global("p5frfb","GLOBAL",1)~ THEN REPLY @902  GOTO rune	//LV13-15 A<4 R=1 C=2
  IF ~!LevelLT(Myself,13)
      LevelLT(Myself,16)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",4)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @901  GOTO rune	//LV13-15 A=4 R=0 C=1
  IF ~!LevelLT(Myself,13)
      LevelLT(Myself,16)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",5)
	  Global("p5frfb","GLOBAL",2)~ THEN REPLY @901  GOTO rune	//LV13-15 A<5 R=2 C=1	  
  IF ~!LevelLT(Myself,16)
      LevelLT(Myself,18)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",4)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @903  GOTO rune	//LV16-17 A<4 R=0 C=3
  IF ~!LevelLT(Myself,16)
      LevelLT(Myself,18)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",4)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @902  GOTO rune	//LV16-17 A=4 R=0 C=2
  IF ~!LevelLT(Myself,16)
      LevelLT(Myself,18)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",5)
	  Global("p5frfb","GLOBAL",1)~ THEN REPLY @902  GOTO rune	//LV16-17 A<5 R=1 C=2
  IF ~!LevelLT(Myself,16)
      LevelLT(Myself,18)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",5)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @901  GOTO rune	//LV16-17 A=5 R=0 C=1
  IF ~!LevelLT(Myself,16)
      LevelLT(Myself,18)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",6)
	  Global("p5frfb","GLOBAL",2)~ THEN REPLY @901  GOTO rune	//LV16-17 A<6 R=2 C=1
  IF ~Level(Myself,18)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",3)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @904  GOTO rune	//LV18	  A<3 R=0 C=4	
  IF ~Level(Myself,18)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",3)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @903  GOTO rune	//LV18	  A=3 R=0 C=3
  IF ~Level(Myself,18)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",4)
	  Global("p5frfb","GLOBAL",1)~ THEN REPLY @903  GOTO rune	//LV18	  A<4 R=1 C=3
  IF ~Level(Myself,18)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",4)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @902  GOTO rune	//LV18	  A=4 R=0 C=2
  IF ~Level(Myself,18)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",5)
	  Global("p5frfb","GLOBAL",2)~ THEN REPLY @902  GOTO rune	//LV18	  A<5 R=2 C=2
  IF ~Level(Myself,18)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",5)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @901  GOTO rune	//LV18	  A=5 R=0 C=1
  IF ~Level(Myself,18)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",6)
	  Global("p5frfb","GLOBAL",3)~ THEN REPLY @901  GOTO rune	//LV18	  A<6 R=3 C=1	
  IF ~!LevelLT(Myself,19)
	  LevelLT(Myself,22)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",4)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @904  GOTO rune	//LV19-21	  A<4 R=0 C=4	
  IF ~!LevelLT(Myself,19)
	  LevelLT(Myself,22)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",4)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @903  GOTO rune	//LV19-21	  A=4 R=0 C=3
  IF ~!LevelLT(Myself,19)
	  LevelLT(Myself,22)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",5)
	  Global("p5frfb","GLOBAL",1)~ THEN REPLY @903  GOTO rune	//LV19-21	  A<5 R=1 C=3
  IF ~!LevelLT(Myself,19)
	  LevelLT(Myself,22)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",5)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @902  GOTO rune	//LV19-21	  A=5 R=0 C=2
  IF ~!LevelLT(Myself,19)
	  LevelLT(Myself,22)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",6)
	  Global("p5frfb","GLOBAL",2)~ THEN REPLY @902  GOTO rune	//LV19-21	  A<6 R=2 C=2
  IF ~!LevelLT(Myself,19)
	  LevelLT(Myself,22)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",6)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @901  GOTO rune	//LV19-21	  A=6 R=0 C=1
  IF ~!LevelLT(Myself,19)
	  LevelLT(Myself,22)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",7)
	  Global("p5frfb","GLOBAL",3)~ THEN REPLY @901  GOTO rune	//LV19-21	  A<7 R=3 C=1
  IF ~!LevelLT(Myself,22)
	  !Global("p5frcadd","GLOBAL",1)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",5)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @904  GOTO rune	//LV22+	  	  A<5 R=0 C=4
  IF ~!LevelLT(Myself,22)
      !Global("p5frcadd","GLOBAL",1)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",5)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @903  GOTO rune	//LV22+	  	  A=5 R=0 C=3
  IF ~!LevelLT(Myself,22)
	  !Global("p5frcadd","GLOBAL",1)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",6)
	  Global("p5frfb","GLOBAL",1)~ THEN REPLY @903  GOTO rune	//LV22+	  	  A<6 R=1 C=3
  IF ~!LevelLT(Myself,22)
	  !Global("p5frcadd","GLOBAL",1)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",6)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @902  GOTO rune	//LV22+	  	  A=6 R=0 C=2
  IF ~!LevelLT(Myself,22)
	  !Global("p5frcadd","GLOBAL",1)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",7)
	  Global("p5frfb","GLOBAL",2)~ THEN REPLY @902  GOTO rune	//LV22+	  	  A<7 R=2 C=2
  IF ~!LevelLT(Myself,22)
      !Global("p5frcadd","GLOBAL",1)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",7)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @901  GOTO rune	//LV22+	  	  A=7 R=0 C=1
  IF ~!LevelLT(Myself,22)
      !Global("p5frcadd","GLOBAL",1)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",8)
	  Global("p5frfb","GLOBAL",3)~ THEN REPLY @901  GOTO rune	//LV22+	  	  A<8 R=3 C=1 
  IF ~!LevelLT(Myself,23)
	  Global("p5frcadd","GLOBAL",1)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",4)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @905  GOTO rune	//额外符文 	  A<4 R=0 C=5
  IF ~!LevelLT(Myself,23)
	  Global("p5frcadd","GLOBAL",1)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",4)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @904  GOTO rune	//额外符文 	  A=4 R=0 C=4 	 
  IF ~!LevelLT(Myself,23)
	  Global("p5frcadd","GLOBAL",1)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",5)
	  Global("p5frfb","GLOBAL",1)~ THEN REPLY @904  GOTO rune	//额外符文 	  A<5 R=1 C=4 	 
  IF ~!LevelLT(Myself,23)
	  Global("p5frcadd","GLOBAL",1)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",5)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @903  GOTO rune	//额外符文 	  A=5 R=0 C=3 	
  IF ~!LevelLT(Myself,23)
	  Global("p5frcadd","GLOBAL",1)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",6)
	  Global("p5frfb","GLOBAL",2)~ THEN REPLY @903  GOTO rune	//额外符文 	  A<6 R=2 C=3  	
  IF ~!LevelLT(Myself,23)
	  Global("p5frcadd","GLOBAL",1)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",6)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @902  GOTO rune	//额外符文 	  A=6 R=0 C=2 	
  IF ~!LevelLT(Myself,23)
	  Global("p5frcadd","GLOBAL",1)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",7)
	  Global("p5frfb","GLOBAL",3)~ THEN REPLY @902  GOTO rune	//额外符文 	  A<7 R=3 C=2 
  IF ~!LevelLT(Myself,23)
	  Global("p5frcadd","GLOBAL",1)
	  Global("p5frfbd","GLOBAL",0)
	  Global("p5fafb","GLOBAL",7)
	  Global("p5frfb","GLOBAL",0)~ THEN REPLY @901  GOTO rune	//额外符文 	  A=7 R=0 C=1 	
  IF ~!LevelLT(Myself,23)
	  Global("p5frcadd","GLOBAL",1)
	  Global("p5frfbd","GLOBAL",0)
	  GlobalLT("p5fafb","GLOBAL",8)
	  Global("p5frfb","GLOBAL",4)~ THEN REPLY @901  GOTO rune	//额外符文 	  A<8 R=4 C=1	 
  IF ~!LevelLT(Myself,23)
	  !GlobalLT("p5frult","GLOBAL",1)
	  Global("p5frultlm","GLOBAL",0)
	  Global("p5frfbd","GLOBAL",0)~ THEN REPLY @1005  GOTO runeult	//究极符文火球		  
  IF ~~ THEN REPLY @1002 GOTO exam
  IF ~~ THEN REPLY @1003 GOTO resetRF1
  IF ~~ THEN REPLY @1004 GOTO close
END

//究极符文火球
IF ~~ runeult
  SAY @1101

  IF ~Global("p5frult","GLOBAL",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FRL01"))~ GOTO clear2 
  IF ~Global("p5frult","GLOBAL",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FRL02"))~ GOTO clear2 
  IF ~Global("p5frult","GLOBAL",3)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FRL03"))~ GOTO clear2
END

IF ~~ rune
  SAY @1100

  IF ~!LevelLT(Myself,3)
      LevelLT(Myself,7)~
        THEN DO ~IncrementGlobal("p5frfb","GLOBAL",1)~ GOTO rune1 

  IF ~!LevelLT(Myself,7)
      LevelLT(Myself,11)~
        THEN DO ~IncrementGlobal("p5frfb","GLOBAL",1)~ GOTO rune2 

  IF ~!LevelLT(Myself,11)
      LevelLT(Myself,15)~
        THEN DO ~IncrementGlobal("p5frfb","GLOBAL",1)~ GOTO rune3 

  IF ~!LevelLT(Myself,15)
      LevelLT(Myself,19)~
        THEN DO ~IncrementGlobal("p5frfb","GLOBAL",1)~ GOTO rune4
		
  IF ~!LevelLT(Myself,19)
      LevelLT(Myself,23)~
        THEN DO ~IncrementGlobal("p5frfb","GLOBAL",1)~ GOTO rune5 

  IF ~!LevelLT(Myself,23)
	  Global("p5frun23","GLOBAL",1)~
        THEN DO ~IncrementGlobal("p5frfb","GLOBAL",1)~ GOTO rune6
END


IF ~~ rune1
  SAY @1201

  IF ~~ THEN REPLY @1211 DO ~SetGlobal("p5f_rune1","LOCALS",1)~ GOTO runefb
  IF ~~ THEN REPLY @1212 DO ~SetGlobal("p5f_rune1","LOCALS",2)~ GOTO runefb
  IF ~~ THEN REPLY @1017 GOTO startRFB  
END

IF ~~ rune2
  SAY @1202

  IF ~~ THEN REPLY @1213 DO ~SetGlobal("p5f_rune2","LOCALS",1)~ GOTO rune1
  IF ~~ THEN REPLY @1214 DO ~SetGlobal("p5f_rune2","LOCALS",2)~ GOTO rune1
  IF ~~ THEN REPLY @1017 GOTO startRFB  
END

IF ~~ rune3
  SAY @1203

  IF ~~ THEN REPLY @1215 DO ~SetGlobal("p5f_rune3","LOCALS",1)~ GOTO rune2
  IF ~~ THEN REPLY @1216 DO ~SetGlobal("p5f_rune3","LOCALS",2)~ GOTO rune2
  IF ~~ THEN REPLY @1017 GOTO startRFB  
END

IF ~~ rune4
  SAY @1204

  IF ~~ THEN REPLY @1217 DO ~SetGlobal("p5f_rune4","LOCALS",1)~ GOTO rune3
  IF ~~ THEN REPLY @1218 DO ~SetGlobal("p5f_rune4","LOCALS",2)~ GOTO rune3
  IF ~~ THEN REPLY @1017 GOTO startRFB  
END

IF ~~ rune5
  SAY @1205

  IF ~~ THEN REPLY @1219 DO ~SetGlobal("p5f_rune5","LOCALS",1)~ GOTO rune4
  IF ~~ THEN REPLY @1220 DO ~SetGlobal("p5f_rune5","LOCALS",2)~ GOTO rune4
  IF ~~ THEN REPLY @1017 GOTO startRFB  
END

IF ~~ rune6
  SAY @1206

  IF ~~ THEN REPLY @1221 DO ~SetGlobal("p5f_rune6","LOCALS",1)~ GOTO rune5
  IF ~~ THEN REPLY @1222 DO ~SetGlobal("p5f_rune6","LOCALS",2)~ GOTO rune5
  IF ~~ THEN REPLY @1017 GOTO startRFB  
END

//查看符文

IF ~~ exam
  SAY @1010 
  IF ~~ THEN REPLY @1011 GOTO runelv1
  IF ~~ THEN REPLY @1012 GOTO runelv2
  IF ~~ THEN REPLY @1013 GOTO runelv3
  IF ~~ THEN REPLY @1014 GOTO runelv4
  IF ~~ THEN REPLY @1015 GOTO runelv5
  IF ~~ THEN REPLY @1016 GOTO runelv6
  IF ~~ THEN REPLY @1017 GOTO startRFB
END

IF ~~ runelv1
  SAY @1021
  IF ~~ THEN REPLY @1017 GOTO exam
END

IF ~~ runelv2
  SAY @1022
  IF ~~ THEN REPLY @1017 GOTO exam
END

IF ~~ runelv3
  SAY @1023
  IF ~~ THEN REPLY @1017 GOTO exam
END

IF ~~ runelv4
  SAY @1024
  IF ~~ THEN REPLY @1017 GOTO exam
END

IF ~~ runelv5
  SAY @1025
  IF ~~ THEN REPLY @1017 GOTO exam
END

IF ~~ runelv6
  SAY @1026
  IF ~~ THEN REPLY @1017 GOTO exam
END

//重置符文火球
IF ~~ resetRF1
  SAY @1050
  IF ~~ THEN REPLY @1051 GOTO resetRF2
  IF ~~ THEN REPLY @1017 GOTO startRFB
END

IF ~~ resetRF2
  SAY @1052
  IF ~~ THEN DO~
    SetGlobal("p5f_rune1","LOCALS",0)
	SetGlobal("p5f_rune2","LOCALS",0)
	SetGlobal("p5f_rune3","LOCALS",0)
	SetGlobal("p5f_rune4","LOCALS",0)
	SetGlobal("p5f_rune5","LOCALS",0)
	SetGlobal("p5f_rune6","LOCALS",0)
	SetGlobal("p5frfbd","GLOBAL",0)
	SetGlobal("p5f_sfpray","GLOBAL",0)
	ApplySpellRES("P5FRREST",Myself)~
  EXIT
END

//燃烬祈唤各等级法术

IF ~~ praylv1
	SAY ~~
	IF ~GLOBAL("p5f_lv1sp01","LOCALS",0)~ THEN REPLY @111 GOTO lv1sp01			//油腻术
	IF ~GLOBAL("p5f_lv1sp02","LOCALS",0)~ THEN REPLY @112 GOTO lv1sp02			//五彩球
	IF ~GLOBAL("p5f_lv1sp03","LOCALS",0)~ THEN REPLY @113 GOTO lv1sp03			//火焰飞弹
	IF ~GLOBAL("p5f_lv1sp04","LOCALS",0)~ THEN REPLY @114 GOTO lv1sp04			//日光护盾
	IF ~GLOBAL("p5f_lv1sp05","LOCALS",0)~ THEN REPLY @115 GOTO lv1sp05			//次级火刃术
	IF ~GLOBAL("p5f_lv1sp06","LOCALS",0)~ THEN REPLY @116 GOTO lv1sp06			//克敌机先
END

IF ~~ praylv1a
	SAY ~~
	IF ~GLOBAL("p5f_lv1asp01","LOCALS",0)~ THEN REPLY @201 GOTO lv1asp01		//多重命死术
	IF ~GLOBAL("p5f_lv1asp02","LOCALS",0)~ THEN REPLY @202 GOTO lv1asp02		//灾厄降临
END

IF ~~ praylv2
	SAY ~~
	IF ~GLOBAL("p5f_lv2sp01","LOCALS",0)~ THEN REPLY @121 GOTO lv2sp01			//隐形术
	IF ~GLOBAL("p5f_lv2sp02","LOCALS",0)~ THEN REPLY @122 GOTO lv2sp02			//灼热射线
	IF ~GLOBAL("p5f_lv2sp03","LOCALS",0)~ THEN REPLY @123 GOTO lv2sp03			//火刃术
	IF ~GLOBAL("p5f_lv2sp04","LOCALS",0)~ THEN REPLY @124 GOTO lv2sp04			//烈焰爆
	IF ~GLOBAL("p5f_lv2sp05","LOCALS",0)~ THEN REPLY @125 GOTO lv2sp05			//烧灼术
	IF ~GLOBAL("p5f_lv2sp06","LOCALS",0)~ THEN REPLY @126 GOTO lv2sp06			//阳炎护身
	IF ~GLOBAL("p5f_lv2sp07","LOCALS",0)~ THEN REPLY @127 GOTO lv2sp07			//坚韧术
END

IF ~~ praylv2a
	SAY ~~
	IF ~GLOBAL("p5f_lv2asp01","LOCALS",0)~ THEN REPLY @203 GOTO lv2asp01		//燃雾术
	IF ~GLOBAL("p5f_lv2asp02","LOCALS",0)~ THEN REPLY @204 GOTO lv2asp02		//燃烧之网
END

IF ~~ praylv3
	SAY ~~
	IF ~GLOBAL("p5f_lv3sp01","LOCALS",0)~ THEN REPLY @131 GOTO lv3sp01			//火焰箭
	IF ~GLOBAL("p5f_lv3sp02","LOCALS",0)~ THEN REPLY @132 GOTO lv3sp02			//微流星
	IF ~GLOBAL("p5f_lv3sp03","LOCALS",0)~ THEN REPLY @133 GOTO lv3sp03			//闪光爆
	IF ~GLOBAL("p5f_lv3sp04","LOCALS",0)~ THEN REPLY @134 GOTO lv3sp04			//灼热光辉
	IF ~GLOBAL("p5f_lv3sp05","LOCALS",0)~ THEN REPLY @135 GOTO lv3sp05			//火花护身术
	IF ~GLOBAL("p5f_lv3sp06","LOCALS",0)~ THEN REPLY @136 GOTO lv3sp06			//火中闪现
END

IF ~~ praylv3a
	SAY ~~
	IF ~GLOBAL("p5f_lv3asp01","LOCALS",0)~ THEN REPLY @205 GOTO lv3asp01		//气爆术
	IF ~GLOBAL("p5f_lv3asp02","LOCALS",0)~ THEN REPLY @206 GOTO lv3asp02		//火焰结界
END

IF ~~ praylv4
	SAY ~~
	IF ~GLOBAL("p5f_lv4sp01","LOCALS",0)~ THEN REPLY @141 GOTO lv4sp01			//星火庇护
	IF ~GLOBAL("p5f_lv4sp02","LOCALS",0)~ THEN REPLY @142 GOTO lv4sp02			//高等隐形
	IF ~GLOBAL("p5f_lv4sp03","LOCALS",0)~ THEN REPLY @143 GOTO lv4sp03			//高等火刃术
	IF ~GLOBAL("p5f_lv4sp04","LOCALS",0)~ THEN REPLY @144 GOTO lv4sp04			//负界防护术
	IF ~GLOBAL("p5f_lv4sp05","LOCALS",0)~ THEN REPLY @145 GOTO lv4sp05			//火焰护盾
	IF ~GLOBAL("p5f_lv4sp06","LOCALS",0)~ THEN REPLY @146 GOTO lv4sp06			//酷热辐射
END

IF ~~ praylv4a
	SAY ~~
	IF ~GLOBAL("p5f_lv4asp01","LOCALS",0)~ THEN REPLY @207 GOTO lv4asp01		//连锁爆炸
	IF ~GLOBAL("p5f_lv4asp02","LOCALS",0)~ THEN REPLY @208 GOTO lv4asp02		//火焰披风
END

IF ~~ praylv5
	SAY ~~
	IF ~GLOBAL("p5f_lv5sp01","LOCALS",0)~ THEN REPLY @151 GOTO lv5sp01			//群体火焰护盾
	IF ~GLOBAL("p5f_lv5sp02","LOCALS",0)~ THEN REPLY @152 GOTO lv5sp02			//高等烈焰爆
	IF ~GLOBAL("p5f_lv5sp03","LOCALS",0)~ THEN REPLY @153 GOTO lv5sp03			//高等烧竭术
	IF ~GLOBAL("p5f_lv5sp04","LOCALS",0)~ THEN REPLY @154 GOTO lv5sp04			//解除防护
	IF ~GLOBAL("p5f_lv5sp05","LOCALS",0)~ THEN REPLY @155 GOTO lv5sp05			//真视
	IF ~GLOBAL("p5f_lv5sp06","LOCALS",0)~ THEN REPLY @156 GOTO lv5sp06			//吞噬魔法
END

IF ~~ praylv5a
	SAY ~~
	IF ~GLOBAL("p5f_lv5asp01","LOCALS",0)~ THEN REPLY @209 GOTO lv5asp01		//燃魂之云
	IF ~GLOBAL("p5f_lv5asp02","LOCALS",0)~ THEN REPLY @210 GOTO lv5asp02		//钻石皮肤
END

IF ~~ praylv6
	SAY ~~
	IF ~GLOBAL("p5f_lv6sp01","LOCALS",0)~ THEN REPLY @161 GOTO lv6sp01			//涤罪之炎
	IF ~GLOBAL("p5f_lv6sp02","LOCALS",0)~ THEN REPLY @162 GOTO lv6sp02			//高等阳炎护身
	IF ~GLOBAL("p5f_lv6sp03","LOCALS",0)~ THEN REPLY @163 GOTO lv6sp03			//群体隐形
	IF ~GLOBAL("p5f_lv6sp04","LOCALS",0)~ THEN REPLY @164 GOTO lv6sp04			//死亡术
	IF ~GLOBAL("p5f_lv6sp05","LOCALS",0)~ THEN REPLY @165 GOTO lv6sp05			//高等星火庇护
	IF ~GLOBAL("p5f_lv6sp06","LOCALS",0)~ THEN REPLY @166 GOTO lv6sp06			//星火斗篷
END

IF ~~ praylv6a
	SAY ~~
	IF ~GLOBAL("p5f_lv6asp01","LOCALS",0)~ THEN REPLY @211 GOTO lv6asp01		//闪耀之星
	IF ~GLOBAL("p5f_lv6asp02","LOCALS",0)~ THEN REPLY @212 GOTO lv6asp02		//星火祝福
END

IF ~~ praylv7
	SAY ~~
	IF ~GLOBAL("p5f_lv7sp01","LOCALS",0)~ THEN REPLY @171 GOTO lv7sp01			//爆裂符印
	IF ~GLOBAL("p5f_lv7sp02","LOCALS",0)~ THEN REPLY @172 GOTO lv7sp02			//红宝石射线
	IF ~GLOBAL("p5f_lv7sp03","LOCALS",0)~ THEN REPLY @173 GOTO lv7sp03			//群体怪物定身
	IF ~GLOBAL("p5f_lv7sp04","LOCALS",0)~ THEN REPLY @174 GOTO lv7sp04			//恐惧法印
	IF ~GLOBAL("p5f_lv7sp05","LOCALS",0)~ THEN REPLY @175 GOTO lv7sp05			//困惑术
END

IF ~~ praylv7a
	SAY ~~
	IF ~GLOBAL("p5f_lv7asp01","LOCALS",0)~ THEN REPLY @213 GOTO lv7asp01		//星火漩涡风暴
	IF ~GLOBAL("p5f_lv7asp02","LOCALS",0)~ THEN REPLY @214 GOTO lv7asp02		//阳炎新星
END

IF ~~ praylv8
	SAY ~~
	IF ~GLOBAL("p5f_lv8sp01","LOCALS",0)~ THEN REPLY @181 GOTO lv8sp01			//法术防护
	IF ~GLOBAL("p5f_lv8sp02","LOCALS",0)~ THEN REPLY @182 GOTO lv8sp02			//焚心术
	IF ~GLOBAL("p5f_lv8sp03","LOCALS",0)~ THEN REPLY @183 GOTO lv8sp03			//摄魂法印
	IF ~GLOBAL("p5f_lv8sp04","LOCALS",0)~ THEN REPLY @184 GOTO lv8sp04			//律令目盲
END

IF ~~ praylv8a
	SAY ~~
	IF ~GLOBAL("p5f_lv8asp01","LOCALS",0)~ THEN REPLY @215 GOTO lv8asp01		//焚灭之焰
END

IF ~~ praylv9
	SAY ~~
	IF ~GLOBAL("p5f_lv9sp01","LOCALS",0)~ THEN REPLY @191 GOTO lv9sp01			//释缚术
	IF ~GLOBAL("p5f_lv9sp02","LOCALS",0)~ THEN REPLY @192 GOTO lv9sp02			//天外之音
	IF ~GLOBAL("p5f_lv9sp03","LOCALS",0)~ THEN REPLY @193 GOTO lv9sp03			//大崩灭术
END

IF ~~ praylv9a
	SAY ~~
	IF ~GLOBAL("p5f_lv9asp01","LOCALS",0)~ THEN REPLY @216 GOTO lv9asp01		//终极流星爆
END

//给予法术
//-----LV1------
IF ~~ lv1sp01
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP101") IncrementGlobal("p5f_prct","GLOBAL",1) SetGlobal("p5f_lv1sp01","LOCALS",1) ~
				 GOTO endpray
END

IF ~~ lv1sp02
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP104")
				 IncrementGlobal("p5f_prct","GLOBAL",1)
				 SetGlobal("p5f_lv1sp02","LOCALS",1) ~ 
			GOTO endpray
END

IF ~~ lv1sp03
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP105") 
				 SetGlobal("p5f_lv1sp03","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv1sp04
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP106") 
				 SetGlobal("p5f_lv1sp04","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv1sp05
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP107") 
				 SetGlobal("p5f_lv1sp05","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv1sp06
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP109") 
				 SetGlobal("p5f_lv1sp06","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END
//------LV1+-------
IF ~~ lv1asp01
  SAY @301
  IF ~~ THEN DO ~AddSpecialAbility("P5FA101") 
				 ApplySpellRES("P5FGS111",Myself)
				 SetGlobal("p5f_lv1asp01","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv1asp02
  SAY @301
  IF ~~ THEN DO ~AddSpecialAbility("P5FA102")
				 ApplySpellRES("P5FGS112",Myself)
				 SetGlobal("p5f_lv1asp02","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END
//------LV2------
IF ~~ lv2sp01
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP202")
				 SetGlobal("p5f_lv2sp01","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv2sp02
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP205")
				 SetGlobal("p5f_lv2sp02","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv2sp03
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP206") 
				 SetGlobal("p5f_lv2sp03","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv2sp04
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP207") 
				 SetGlobal("p5f_lv2sp04","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv2sp05
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP209") 
				 SetGlobal("p5f_lv2sp05","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv2sp06
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP211") 
				 SetGlobal("p5f_lv2sp06","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv2sp07
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP212") 
				 SetGlobal("p5f_lv2sp07","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

//-----LV2+---------
IF ~~ lv2asp01
  SAY @301
  IF ~~ THEN DO ~AddSpecialAbility("P5FA201")
				 ApplySpellRES("P5FGS121",Myself)
				 SetGlobal("p5f_lv2asp01","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv2asp02
  SAY @301
  IF ~~ THEN DO ~AddSpecialAbility("P5FA202")
				 ApplySpellRES("P5FGS122",Myself)
				 SetGlobal("p5f_lv2asp02","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

//------LV3-------
IF ~~ lv3sp01
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP302") 
				 SetGlobal("p5f_lv3sp01","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv3sp02
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP303") 
				 SetGlobal("p5f_lv3sp02","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv3sp03
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP306") 
				 SetGlobal("p5f_lv3sp03","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv3sp04
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP307") 
				 SetGlobal("p5f_lv3sp04","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv3sp05
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP308") 
				 SetGlobal("p5f_lv3sp05","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv3sp06
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP310") 
				 SetGlobal("p5f_lv3sp06","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

//-----LV3+---------
IF ~~ lv3asp01
  SAY @301
  IF ~~ THEN DO ~AddSpecialAbility("P5FA301") 
				 ApplySpellRES("P5FGS131",Myself)
				 SetGlobal("p5f_lv3asp01","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv3asp02
  SAY @301
  IF ~~ THEN DO ~AddSpecialAbility("P5FA302") 
				 ApplySpellRES("P5FGS132",Myself)
				 SetGlobal("p5f_lv3asp02","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

//-----LV4-------
IF ~~ lv4sp01
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP401") 
				 SetGlobal("p5f_lv4sp01","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv4sp02
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP404") 
				 SetGlobal("p5f_lv4sp02","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv4sp03
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP405") 
				 SetGlobal("p5f_lv4sp03","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv4sp04
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP407") 
				 SetGlobal("p5f_lv4sp04","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv4sp05
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP403") 
				 SetGlobal("p5f_lv4sp05","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv4sp06
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP409")
				 SetGlobal("p5f_lv4sp06","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

//------LV4+------
IF ~~ lv4asp01
  SAY @301
  IF ~~ THEN DO ~AddSpecialAbility("P5FA401")
				 ApplySpellRES("P5FGS141",Myself)
				 SetGlobal("p5f_lv4asp01","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv4asp02
  SAY @301
  IF ~~ THEN DO ~AddSpecialAbility("P5FA402") 
				 ApplySpellRES("P5FGS142",Myself)
				 SetGlobal("p5f_lv4asp02","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

//------LV5-------
IF ~~ lv5sp01
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP507") 
				 SetGlobal("p5f_lv5sp01","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv5sp02
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP508") 
				 SetGlobal("p5f_lv5sp02","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv5sp03
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP509") 
				 SetGlobal("p5f_lv5sp03","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv5sp04
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP510") 
				 SetGlobal("p5f_lv5sp04","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv5sp05
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("SPPR505") 
				 SetGlobal("p5f_lv5sp05","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv5sp06
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP511") 
				 SetGlobal("p5f_lv5sp06","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

//------LV5+------
IF ~~ lv5asp01
  SAY @301
  IF ~~ THEN DO ~AddSpecialAbility("P5FA501")
				 ApplySpellRES("P5FGS151",Myself)
				 SetGlobal("p5f_lv5asp01","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv5asp02
  SAY @301
  IF ~~ THEN DO ~AddSpecialAbility("P5FA502") 
				 ApplySpellRES("P5FGS152",Myself)
				 SetGlobal("p5f_lv5asp02","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

//-------LV6--------

IF ~~ lv6sp01
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP604") 
				 SetGlobal("p5f_lv6sp01","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv6sp02
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP606") 
				 SetGlobal("p5f_lv6sp02","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv6sp03
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP607") 
				 SetGlobal("p5f_lv6sp03","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv6sp04
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP603") 
				 SetGlobal("p5f_lv6sp04","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv6sp05
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP608") 
				 SetGlobal("p5f_lv6sp05","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv6sp06
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP609") 
				 SetGlobal("p5f_lv6sp06","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

//------LV6+------
IF ~~ lv6asp01
  SAY @301
  IF ~~ THEN DO ~AddSpecialAbility("P5FA601")
				 ApplySpellRES("P5FGS161",Myself)
				 SetGlobal("p5f_lv6asp01","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv6asp02
  SAY @301
  IF ~~ THEN DO ~AddSpecialAbility("P5FA602") 
				 ApplySpellRES("P5FGS162",Myself)
				 SetGlobal("p5f_lv6asp02","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

//------LV7-------
IF ~~ lv7sp01
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP704") 
				 SetGlobal("p5f_lv7sp01","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv7sp02
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP705") 
				 SetGlobal("p5f_lv7sp02","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv7sp03
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP706") 
				 SetGlobal("p5f_lv7sp03","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv7sp04
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("SPPR706") 
				 SetGlobal("p5f_lv7sp04","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv7sp05
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("SPPR709") 
				 SetGlobal("p5f_lv7sp05","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

//------LV7+------
IF ~~ lv7asp01
  SAY @301
  IF ~~ THEN DO ~AddSpecialAbility("P5FA701") 
				 ApplySpellRES("P5FGS171",Myself)
				 SetGlobal("p5f_lv7asp01","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv7asp02
  SAY @301
  IF ~~ THEN DO ~AddSpecialAbility("P5FA702") 
				 ApplySpellRES("P5FGS172",Myself)
				 SetGlobal("p5f_lv7asp02","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END


//-------lv8--------
IF ~~ lv8sp01
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP801") 
				 SetGlobal("p5f_lv8sp01","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv8sp02
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP802") 
				 SetGlobal("p5f_lv8sp02","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv8sp03
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP804") 
				 SetGlobal("p5f_lv8sp03","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv8sp04
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP805") 
				 SetGlobal("p5f_lv8sp04","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

//-------LV8+--------
IF ~~ lv8asp01
  SAY @301
  IF ~~ THEN DO ~AddSpecialAbility("P5FA801") 
				 ApplySpellRES("P5FGS181",Myself)
				 SetGlobal("p5f_lv8asp01","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

//------LV9-------
IF ~~ lv9sp01
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP901") 
				 SetGlobal("p5f_lv9sp01","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv9sp02
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP902") 
				 SetGlobal("p5f_lv9sp02","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

IF ~~ lv9sp03
  SAY @300
  IF ~~ THEN DO ~AddSpecialAbility("P5FP904") 
				 SetGlobal("p5f_lv9sp03","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END

//--------LV9+---------
IF ~~ lv9asp01
  SAY @301
  IF ~~ THEN DO ~AddSpecialAbility("P5FA901") 
				 ApplySpellRES("P5FGS191",Myself)
				 SetGlobal("p5f_lv9asp01","LOCALS",1) 
				 IncrementGlobal("p5f_prct","GLOBAL",1)~ 
			GOTO endpray
END


IF ~~ endpray
  SAY @302
  IF ~~ THEN DO~SetGlobal("p5f_sfpray","GLOBAL",0)~
  EXIT
END  

//-------------------------
//-----给予符文火球--------
//-------------------------


IF ~~ runefb
  SAY @800

  IF ~!LevelLT(Myself,3)
      LevelLT(Myself,7)~
        THEN DO ~~ GOTO runefb1 

  IF ~!LevelLT(Myself,7)
      LevelLT(Myself,11)~
        THEN DO ~~ GOTO runefb2 

  IF ~!LevelLT(Myself,11)
      LevelLT(Myself,15)~
        THEN DO ~~ GOTO runefb3 

  IF ~!LevelLT(Myself,15)
      LevelLT(Myself,19)~
        THEN DO ~~ GOTO runefb4
		
  IF ~!LevelLT(Myself,19)
      LevelLT(Myself,23)~
        THEN DO ~~ GOTO runefb5 

  IF ~!LevelLT(Myself,23)~
        THEN DO ~~ GOTO runefb6

END

IF ~~ clear
  SAY @802
  IF ~~ THEN DO ~
//  Actionoverride(Myself,RemoveSpellRES("P5FRST"))
//  Actionoverride(Myself,AddSpecialAbility("P5FRST"))
  RemoveSpellRES("P5FR000")
  SetGlobal("p5f_rune1","LOCALS",0)
  SetGlobal("p5f_rune2","LOCALS",0)
  SetGlobal("p5f_rune3","LOCALS",0)
  SetGlobal("p5f_rune4","LOCALS",0)
  SetGlobal("p5f_rune5","LOCALS",0)
  SetGlobal("p5f_rune6","LOCALS",0)
  SetGlobal("p5f_sfpray","GLOBAL",0)
  SetGlobal("p5frfbd","GLOBAL",1)~
  EXIT
END

IF ~~ clear2
  SAY @802
  IF ~~ THEN DO ~
  SetGlobal("p5frultlm","GLOBAL",1)
  SetGlobal("p5f_sfpray","GLOBAL",0)
  SetGlobal("p5frfbd","GLOBAL",1)~
  EXIT
END

IF ~~ runefb1
  SAY @801

  IF ~Global("p5f_rune1","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR001"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR002"))~ GOTO clear
END

IF ~~ runefb2
  SAY @801

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR003"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR004"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR005"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR006"))~ GOTO clear
END

IF ~~ runefb3
  SAY @801

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR007"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR008"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR009"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR010"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR011"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR012"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR013"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR014"))~ GOTO clear
END

IF ~~ runefb4
  SAY @801

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR015"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR016"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR017"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR018"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR019"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR020"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR021"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR022"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR023"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR024"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR025"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR026"))~ GOTO clear		

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR027"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR028"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR029"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR030"))~ GOTO clear		
			
END

IF ~~ runefb5
  SAY @801

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR031"))~ GOTO clear 
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR032"))~ GOTO clear 		
  
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR033"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR034"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR035"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR036"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR037"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR038"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR039"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR040"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR041"))~ GOTO clear		

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR042"))~ GOTO clear	

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR043"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR044"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR045"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR046"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR047"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR048"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR049"))~ GOTO clear	

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR050"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR051"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR052"))~ GOTO clear		

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR053"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR054"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR055"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR056"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR057"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR058"))~ GOTO clear		

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR059"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR060"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR061"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR062"))~ GOTO clear
		
END

IF ~~ runefb6
  SAY @801
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR063"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR064"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR065"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR066"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR067"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR068"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR069"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR070"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR071"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR072"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR073"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR074"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR075"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR076"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR077"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR078"))~ GOTO clear			
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR079"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR080"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR081"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR082"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR083"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR084"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR085"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR086"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR087"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR088"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR089"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR090"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR091"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR092"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR093"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",1)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR094"))~ GOTO clear			
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR095"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR096"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR097"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR098"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR099"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR100"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR101"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR102"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR103"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR104"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR105"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR106"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR107"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR108"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR109"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",1)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR110"))~ GOTO clear			
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR111"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR112"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR113"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR114"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR115"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR116"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR117"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",1)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR118"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR119"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR120"))~ GOTO clear

  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR121"))~ GOTO clear
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",1)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR122"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR123"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",1)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR124"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",1)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR125"))~ GOTO clear		
		
  IF ~Global("p5f_rune1","LOCALS",2)
	  Global("p5f_rune2","LOCALS",2)
	  Global("p5f_rune3","LOCALS",2)
	  Global("p5f_rune4","LOCALS",2)
	  Global("p5f_rune5","LOCALS",2)
	  Global("p5f_rune6","LOCALS",2)~
        THEN DO ~Actionoverride(Myself,AddSpecialAbility("P5FR126"))~ GOTO clear		
		
END