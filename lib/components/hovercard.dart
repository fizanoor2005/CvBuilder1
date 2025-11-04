import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class Hovercard extends StatefulWidget {
  final String title;
  final String description1;
  final String description2;
  final String assets;
  final double iconsize;


  const Hovercard({super.key,
  required this.title,
  required this.description1,
  required this.description2,
  required this.assets,
  this.iconsize=30,

  
  }
  );

  @override
  State<Hovercard> createState() => _HovercardState();
}

class _HovercardState extends State<Hovercard> {
  var hover = false;

  @override
  Widget build(BuildContext context) {
    return  MouseRegion(
                          onEnter: (event) {
                            setState(() {
                              hover = true;
                            });
                          },
                          onExit: (event) {
                            setState(() {
                              hover = false;
                            });
                          },
                          child: Container(
                            // height: 300.h,
                            width: 400.w,
                            decoration: BoxDecoration(
                              color: Color(0xffFFFFFF),
                              gradient: hover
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
                              child: Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    CircleAvatar(
                                      radius: 45.r,
                                      backgroundColor: hover
                                          ? Color(0xffFFFFFF).withOpacity(0.2)
                                          : Color(
                                              0xff2C60EB0D,
                                            ).withOpacity(0.1),
                                      child: Image.asset(
                                        widget.assets,
                                        height: widget.iconsize.r,
                                        color: hover
                                            ? Color(0xffFFFFFF)
                                            : null,
                                      ),
                                    ),
                                    SizedBox(height: 15.h),

                                    Text(
                                     widget.title,
                                      style: TextStyle(
                                        fontFamily: "font1",
                                        fontWeight: FontWeight.w600,
                                        fontSize: 18.sp,
                                        color: hover
                                            ? Colors.white
                                            : Colors.black,
                                      ),
                                    ),

                                    SizedBox(height: 20.h),

                                    Text(
                                      widget.description1,
                                      style: TextStyle(
                                        fontFamily: "font",
                                        fontWeight: FontWeight.w400,
                                        fontSize: 18.sp,
                                        color: hover
                                            ? Color(0xffFFFFFF)
                                            : Color(0xff584F6F),
                                      ),
                                    ),

                                    Text(
                                     widget.description2,
                                      style: TextStyle(
                                        fontFamily: "font",
                                        fontWeight: FontWeight.w400,
                                        fontSize: 18.sp,
                                        color: hover
                                            ? Color(0xffFFFFFF)
                                            : Color(0xff584F6F),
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