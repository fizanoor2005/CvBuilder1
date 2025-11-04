import 'package:flutter/material.dart';
import 'package:flutter_application_1/components/hovercard.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:hovering/hovering.dart';

class Showscreen extends StatefulWidget {
  const Showscreen({super.key});

  @override
  State<Showscreen> createState() => _ShowscreenState();
}

class _ShowscreenState extends State<Showscreen> {
  var hover = false;
  var hover1 = false;
  var hover2 = false;
  var hover3 = false;
  var hover4 = false;
  var hover5 = false;


  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            top: size.height * 0.1,
            bottom: size.height * 0.1,
            left: size.width * 0.10,
            right: size.width * 0.10,
          ),
          child: Container(
            child: Column(
              children: [
                Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "Every Thing You need To ",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 30.sp,
                          fontFamily: "font1",
                        ),
                      ),
                      ShaderMask(
                        shaderCallback: (bounds) {
                          return const LinearGradient(
                            colors: [Color(0xff8A38F5), Color(0xff2C60EB)],
                          ).createShader(bounds);
                        },
                        child: Text(
                          "stand out",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 30.sp,
                            fontFamily: "font1",
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: size.height * 0.008),
                Container(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "“From smart parsing to modern templates, we’ve packed all the",
                            style: TextStyle(
                              color: Color(0xff584F6F),
                              fontFamily: "font",
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "tools to make your resume shine",
                            style: TextStyle(
                              color: Color(0xff584F6F),
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w400,

                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: size.height * 0.06),
                  child: Container(
                    decoration: BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          spreadRadius: 10,
                          offset: Offset(0, 3),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: Wrap(
                      runSpacing: 30,
                      spacing: 20,
                      children: [                 
                        Hovercard(title:"Upload Your resume" , description1:  "Drag & drop your old resume and let us ", description2:  "upgrade it instantly.", assets: "assets/vector.png",),                   
                        MouseRegion(
                         
                          onEnter: (event) {
                            setState(() {
                              hover1 = true;
                            });
                          },
                          onExit: (event) {
                            setState(() {
                              hover1 = false;
                            });
                          },
                          child: Container(
                            width: 400.w,
                            decoration: BoxDecoration(
                              color: Color(0xffFFFFFF),
                              gradient: hover1
                                  ? LinearGradient(
                                      colors: [
                                        Color(0xff8A38F5),
                                        Color(0xff2C60EB),
                                      ],
                                      begin: AlignmentGeometry.topLeft,
                                    )
                                  : null,
                            ),
                            // color: Color(0xffFFFFFF),
                            child: Padding(
                              padding: EdgeInsets.only(top: 35.h, bottom: 35.h,left: 10.w,right: 10.w),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                          
                                children: [
                                  CircleAvatar(
                                    radius: 45.r,
                                    backgroundColor: hover1
                                          ? Color(0xffFFFFFF).withOpacity(0.2)
                                          : Color(
                                              0xff2C60EB0D,
                                            ).withOpacity(0.1),
                                    child: Image.asset(
                                      "assets/vector (1).png",
                                      height: 30.r,
                                        color: hover1
                                            ? Color(0xffFFFFFF)
                                       : Color(0xff2C60EB),
                                            

                                    ),
                                  ),
                                  SizedBox(height: 15.h),
                          
                                  Text(
                                    "Start Editing",
                                    style: TextStyle(
                                      fontFamily: "font1",
                                      fontWeight: FontWeight.w600,
                                      fontSize: 18.sp,
                                       color: hover1
                                            ? Color(0xffFFFFFF)
                                            : Colors.black,
                                    ),
                                  ),
                          
                                  SizedBox(height: 20.h),
                          
                                  // size.width>=450?Text("Drag & drop your old resume and let us ",style: TextStyle(fontFamily: "font",fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xffFFFFFF)),):
                                  Text(
                                    "Drag & drop your old resume and let us ",
                                    style: TextStyle(
                                      fontFamily: "font",
                                      fontWeight: FontWeight.w400,
                                      fontSize: 18.sp,
                                       color: hover1
                                            ? Color(0xffFFFFFF)
                                            : Color(0xff584F6F),
                                    ),
                                  ),
                          
                                  // size.width>=450?Text("upgrade it instantly.",style: TextStyle(fontFamily: "font",fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xffFFFFFF)),):
                                  Text(
                                    "upgrade it instantly.",
                                    style: TextStyle(
                                      fontFamily: "font",
                                      fontWeight: FontWeight.w400,
                                      fontSize: 18.sp,
                                       color: hover1
                                            ? Color(0xffFFFFFF)
                                            : Color(0xff584F6F),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        MouseRegion(
                          onEnter: (event) {
                            setState(() {
                              hover2 = true;
                            });
                          },
                          onExit: (event) {
                            setState(() {
                              hover2 = false;
                            });
                          },
                          child: Container(
                            // height: 160,
                            width: 400.w,
                            decoration: BoxDecoration(
                              color: Color(0xffFFFFFF),
                              gradient: hover2
                                  ? LinearGradient(
                                      colors: [
                                        Color(0xff8A38F5),
                                        Color(0xff2C60EB),
                                      ],
                                      begin: AlignmentGeometry.topLeft,
                                    )
                                  : null,
                            ),
                            child: Padding(
                              padding: EdgeInsets.only(top: 35.h, bottom: 35.h,left: 10.w,right: 10.w),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                          
                                children: [
                                  CircleAvatar(
                                    radius: 45.r,
                                    backgroundColor: hover2
                                          ? Color(0xffFFFFFF).withOpacity(0.2)
                                          : Color(
                                              0xff2C60EB0D,
                                            ).withOpacity(0.1),
                                    child: Image.asset(
                                      "assets/group 11.png",
                                      height: 30.r,
                                        color: hover2
                                            ? Color(0xffFFFFFF)
                                            : null,
                                    ),
                                  ),
                                  SizedBox(height: 15.h),
                          
                                  // size.width>=450?Text("Safe & Private",style: TextStyle(fontFamily: "font1",fontWeight: FontWeight.w600,fontSize: 12),):
                                  Text(
                                    "Safe & Private",
                                    style: TextStyle(
                                      fontFamily: "font1",
                                      fontWeight: FontWeight.w600,
                                      fontSize: 18.sp,
                                       color: hover2
                                            ? Color(0xffFFFFFF)
                                            : Colors.black,
                                    ),
                                  ),
                          
                                  SizedBox(height: 20.h),
                          
                                  // size.width>450?Text("Drag & drop your old resume and let us ",style: TextStyle(fontFamily: "font",fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xff584F6F)),):
                                  Text(
                                    "Drag & drop your old resume and let us ",
                                    style: TextStyle(
                                      fontFamily: "font",
                                      fontWeight: FontWeight.w400,
                                      fontSize: 18.sp,
                                      color: hover2
                                            ? Color(0xffFFFFFF)
                                            : Color(0xff584F6F),
                                    ),
                                  ),
                          
                                  //  size.width>=450? Text("upgrade it instantly.",style: TextStyle(fontFamily: "font",fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xff584F6F)),):
                                  Text(
                                    "upgrade it instantly.",
                                    style: TextStyle(
                                      fontFamily: "font",
                                      fontWeight: FontWeight.w400,
                                      fontSize: 18.sp,
                                       color: hover2
                                            ? Color(0xffFFFFFF)
                                            : Color(0xff584F6F),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        MouseRegion(
                          onEnter: (event) {
                            setState(() {
                              hover3 = true;
                            });
                          },
                          onExit: (event) {
                            setState(() {
                              hover3 = false;
                            });
                          },
                          child: Container(
                            // height: 160,
                            width: 400.w,
                           decoration: BoxDecoration(
                              color: Color(0xffFFFFFF),
                              gradient: hover3
                                  ? LinearGradient(
                                      colors: [
                                        Color(0xff8A38F5),
                                        Color(0xff2C60EB),
                                      ],
                                      begin: AlignmentGeometry.topLeft,
                                    )
                                  : null,
                            ),
                            child: Padding(
                              padding: EdgeInsets.only(top: 35.h, bottom: 35.h,left: 10.w,right: 10.w),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                          
                                children: [
                                  CircleAvatar(
                                    radius: 45.r,
                                    backgroundColor: hover3
                                          ? Color(0xffFFFFFF).withOpacity(0.2)
                                          : Color(
                                              0xff2C60EB0D,
                                            ).withOpacity(0.1),
                                    child: Image.asset(
                                      "assets/vector (2).png",
                                      height: 30.r,
                                        color: hover3
                                            ? Color(0xffFFFFFF)
                                            : null,
                                    ),
                                  ),
                                  SizedBox(height: 15.h),
                          
                                  // size.width>=450?Text("Beautiful Template",style: TextStyle(fontFamily: "font1",fontWeight: FontWeight.w600,fontSize: 12),):
                                  Text(
                                    "Beautiful Template",
                                    style: TextStyle(
                                      fontFamily: "font1",
                                      fontWeight: FontWeight.w600,
                                      fontSize: 18.sp,
                                       color: hover3
                                            ? Color(0xffFFFFFF)
                                            : null,
                                    ),
                                  ),
                          
                                  SizedBox(height: 20.h),
                          
                                  // size.width>450?Text("Drag & drop your old resume and let us ",style: TextStyle(fontFamily: "font",fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xff584F6F)),):
                                  Text(
                                    "Drag & drop your old resume and let us ",
                                    style: TextStyle(
                                      fontFamily: "font",
                                      fontWeight: FontWeight.w400,
                                      fontSize: 18.sp,
                                       color: hover3
                                            ? Color(0xffFFFFFF)
                                            : Color(0xff584F6F),
                                    ),
                                  ),
                          
                                  //  size.width>=450? Text("upgrade it instantly.",style: TextStyle(fontFamily: "font",fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xff584F6F)),):
                                  Text(
                                    "upgrade it instantly.",
                                    style: TextStyle(
                                      fontFamily: "font",
                                      fontWeight: FontWeight.w400,
                                      fontSize: 18.sp,
                                     color: hover3
                                            ? Color(0xffFFFFFF)
                                            : Color(0xff584F6F),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        MouseRegion(
                         
                          onEnter: (event) {
                            setState(() {
                              hover4 = true;
                            });
                          },
                          onExit: (event) {
                            setState(() {
                              hover4 = false;
                            });
                          },
                          child: Container(
                            width: 400.w,
   decoration: BoxDecoration(
                              color: Color(0xffFFFFFF),
                              gradient: hover4
                                  ? LinearGradient(
                                      colors: [
                                        Color(0xff8A38F5),
                                        Color(0xff2C60EB),
                                      ],
                                      begin: AlignmentGeometry.topLeft,
                                    )
                                  : null,
                            ),
                            child: Padding(
                              padding: EdgeInsets.only(top: 35.h, bottom: 35.h,left: 10.w,right: 10.w),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    radius: 45.r,
                                    backgroundColor:  hover4
                                          ? Color(0xffFFFFFF).withOpacity(0.2)
                                          : Color(
                                              0xff2C60EB0D,
                                            ).withOpacity(0.1),
                                    child: Image.asset(
                                      "assets/vector (3).png",
                                      height: 30.r,
                                        color: hover4
                                            ? Color(0xffFFFFFF)
                                            : null,
                                    ),
                                  ),
                                  SizedBox(height: 15.h),
                                  Text(
                                    "Safe and secure",
                                    style: TextStyle(
                                      fontFamily: "font1",
                                      fontWeight: FontWeight.w600,
                                      fontSize: 18.sp,
                                       color: hover4
                                            ? Color(0xffFFFFFF)
                                            : null,
                                    ),
                                  ),
                          
                                  SizedBox(height: 20.h),
                          
                                  // size.width>450?Text("Drag & drop your old resume and let us ",style: TextStyle(fontFamily: "font",fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xff584F6F)),):
                                  Text(
                                    "Drag & drop your old resume and let us ",
                                    style: TextStyle(
                                      fontFamily: "font",
                                      fontWeight: FontWeight.w400,
                                      fontSize: 18.sp,
                                       color: hover4
                                            ? Color(0xffFFFFFF)
                                            : Color(0xff584F6F),
                                    ),
                                  ),
                          
                                  //  size.width>=450? Text("upgrade it instantly.",style: TextStyle(fontFamily: "font",fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xff584F6F)),):
                                  Text(
                                    "upgrade it instantly.",
                                    style: TextStyle(
                                      fontFamily: "font",
                                      fontWeight: FontWeight.w400,
                                      fontSize: 18.sp,
                                       color: hover4
                                            ? Color(0xffFFFFFF)
                                            : Color(0xff584F6F),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        MouseRegion(
                          onEnter: (event) {
                            setState(() {
                              hover5 = true;
                            });
                          },
                          onExit: (event) {
                            setState(() {
                              hover5 = false;
                            });
                          },
                          child: Container(
                            // height: 160,
                            width: 400.w,
                            decoration: BoxDecoration(
                              color: Color(0xffFFFFFF),
                              gradient: hover5
                                  ? LinearGradient(
                                      colors: [
                                        Color(0xff8A38F5),
                                        Color(0xff2C60EB),
                                      ],
                                      begin: AlignmentGeometry.topLeft,
                                    )
                                  : null,
                            ),
                            child: Padding(
                              padding: EdgeInsets.only(top: 35.h, bottom: 35.h,left: 10.w,right: 10.w),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                          
                                children: [
                                  CircleAvatar(
                                    radius: 45.r,
                                    backgroundColor: hover5
                                          ? Color(0xffFFFFFF).withOpacity(0.2)
                                          : Color(
                                              0xff2C60EB0D,
                                            ).withOpacity(0.1),
                                    child: Image.asset(
                                      "assets/vector (4).png",
                                        color: hover5
                                            ? Color(0xffFFFFFF)
                                            : null,
                                      height: 30.r,
                                    ),
                                  ),
                                  SizedBox(height: 15.h),
                          
                                  // size.width>=450?Text("Downloaded",style: TextStyle(fontFamily: "font1",fontWeight: FontWeight.w600,fontSize: 12),):
                                  Text(
                                    "Downloaded",
                                    style: TextStyle(
                                      fontFamily: "font1",
                                      fontWeight: FontWeight.w600,
                                      fontSize: 18.sp,
                                       color: hover5
                                            ? Color(0xffFFFFFF)
                                            : null,
                                    ),
                                  ),
                          
                                  SizedBox(height: 20.h),
                          
                                  // size.width>450?Text("Drag & drop your old resume and let us ",style: TextStyle(fontFamily: "font",fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xff584F6F)),):
                                  Text(
                                    "Drag & drop your old resume and let us ",
                                    style: TextStyle(
                                      fontFamily: "font",
                                      fontWeight: FontWeight.w400,
                                      fontSize: 18.sp,
                                       color: hover5
                                            ? Color(0xffFFFFFF)
                                            : Color(0xff584F6F),
                                    ),
                                  ),
                          
                                  //  size.width>=450? Text("upgrade it instantly.",style: TextStyle(fontFamily: "font",fontWeight: FontWeight.w400,fontSize: 12,color: Color(0xff584F6F)),):
                                  Text(
                                    "upgrade it instantly.",
                                    style: TextStyle(
                                      fontFamily: "font",
                                      fontWeight: FontWeight.w400,
                                      fontSize: 18.sp,
                                       color: hover5
                                            ? Color(0xffFFFFFF)
                                            : Color(0xff584F6F),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
