import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_app/bloc/GetAllConsultantJoinOrder/StateGetAllConsultantJoinOrder.dart';
import 'package:flutter_app/bloc/GetAllConsultantJoinOrder/cubitGetAllConsultantJoinOrder.dart';
import 'package:flutter_app/componennt/Save_thing.dart';
import 'package:flutter_app/model/GetAllConsultantJoinOrdersModel.dart';
import 'package:flutter_app/pages/get_Requst_by_id.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class RequestsScreen extends StatelessWidget {
  const RequestsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double fem = MediaQuery.of(context).size.width;
    return BlocProvider(
      create: (BuildContext context) => GetAllConsultantJoinOrdersCubit()..getGetAllConsultantJoinOrder(),
      child: BlocConsumer<GetAllConsultantJoinOrdersCubit, GetAllConsultantJoinOrderState>(
        listener: (context, state) {},
        builder: (context, state) {
          var allConsultantJoinOrdersModel = GetAllConsultantJoinOrdersCubit.get(context).getAllConsultantJoinOrdersModel;
          if (state is GetAllConsultantJoinOrderLodingState) {
            return Center(child: CircularProgressIndicator(color: Color(0xFF60E1CB)));
          } else if (state is GetAllConsultantJoinOrderSuccessState) {
            var allConsultantJoinOrdersModel = GetAllConsultantJoinOrdersCubit.get(context).getAllConsultantJoinOrdersModel;
            return ConditionalBuilder(
              condition: allConsultantJoinOrdersModel.consultants != null,
              builder: (context) => Container(
                child: Stack(
                  children: [
                    Container(
                      width: fem,
                      height: fem / 6,
                      decoration: BoxDecoration(
                        color: Color(0xFF60E1CB),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 0,
                            bottom: -70,
                            right: 30,
                            child: Opacity(
                              opacity: 1,
                              child: SizedBox(
                                width: fem,
                                height: fem / 9,
                                child: SvgPicture.network(
                                  'assets/vectors/mask_group_1_x2.svg',
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 0,
                            bottom: -100,
                            left: 300,
                            child: Transform.translate(
                              offset: Offset(45, -45),
                              child: Opacity(
                                opacity: 1,
                                child: SizedBox(
                                  width: fem,
                                  height: fem / 6,
                                  child: SvgPicture.network(
                                    'assets/vectors/vector_2_x2.svg',
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 0,
                            bottom: -100,
                            left: -500,
                            child: Transform.translate(
                              offset: Offset(90, -90),
                              child: Opacity(
                                opacity: 1,
                                child: SizedBox(
                                  width: fem,
                                  height: fem / 6,
                                  child: SvgPicture.network(
                                    'assets/vectors/vector_2_x2.svg',
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 25,
                            left: 60,
                            right: 60,
                            child: Center(
                              child: Container(
                                child: Center(
                                  child: Text(
                                    'All orders',
                                    style: GoogleFonts.getFont(
                                      'Roboto Condensed',
                                      fontWeight: FontWeight.w900,
                                      fontSize: 30,
                                      height: 1.1,
                                      letterSpacing: -0.9,
                                      color: Color(0xFF292525),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 69,
                            left: 60,
                            right: 60,
                            child: Opacity(
                              opacity: 0.6,
                              child: Text(
                                'Requests to join the platform',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.getFont(
                                  'DM Sans',
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  height: 1.6,
                                  color: Color(0xFF292525),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 110,
                      right: 50,
                      left: 50,
                      child: Container(
                        width: fem,
                        height: fem,
                        decoration: BoxDecoration(
                          color: Color(0xFFE9FBF8),
                          borderRadius: BorderRadius.circular(40),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(30, 50, 30, 50),
                          child: GridView.builder(
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4,
                              childAspectRatio: (fem / 4) / (fem / 5),
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                            ),
                            itemCount: allConsultantJoinOrdersModel.consultants!.length,
                            itemBuilder: (context, index) {
                              var order = allConsultantJoinOrdersModel.consultants![index];
                              return Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Color(0xFFFDFDFF),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Color(0x0F07003B),
                                      offset: Offset(0, 58),
                                      blurRadius: 38,
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        color: Color(0xFF60E1CB),
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(12),
                                          topRight: Radius.circular(12),
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Color(0x0F07003B),
                                            offset: Offset(0, 58),
                                            blurRadius: 38,
                                          ),
                                        ],
                                      ),
                                      width: double.infinity,
                                      height: fem / 42,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Image(
                                                image: AssetImage('assets/images/aayy.png'),
                                                width: 55,
                                                height: 55,
                                              ),
                                            ],
                                          ),
                                          Container(
                                            margin: EdgeInsets.fromLTRB(0, 18, 20, 6),
                                            child: Column(
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  '${order.name}',
                                                  style: GoogleFonts.getFont(
                                                    'Roboto Condensed',
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 18,
                                                    color: Color(0xFF292525),
                                                  ),
                                                ),
                                                SizedBox(height: 4),
                                                Opacity(
                                                  opacity: 0.7,
                                                  child: Text(
                                                    '${order.domainNames.toString()}',
                                                    style: GoogleFonts.getFont(
                                                      'DM Sans',
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 10,
                                                      color: Color(0xFF000000),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(height: 8),
                                                Row(
                                                  children: [
                                                    TextButton(
                                                      onPressed: () {
                                                        saveThing.OrderId=order.id;
                                                        Navigator.push(
                                                          context,
                                                          MaterialPageRoute(
                                                            builder: (context) => get_Requst_by_id(),
                                                          ),
                                                        );
                                                      },
                                                      child: Text(
                                                        'Read More',
                                                        style: GoogleFonts.getFont(
                                                          'DM Sans',
                                                          fontWeight: FontWeight.w700,
                                                          fontSize: 14,
                                                          color: Color(0xFF7BC0E3),
                                                        ),
                                                      ),
                                                    ),
                                                    SizedBox(width: 8),
                                                    SvgPicture.network(
                                                      'assets/vectors/group_5_x2.svg',
                                                      width: 28,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              fallback: (BuildContext context) => Center(child: CircularProgressIndicator(color: Color(0xFF60E1CB))),
            );
          } else if(allConsultantJoinOrdersModel.consultants!.isEmpty){
            return Center( child: Text(
              'No JoinOrder added',
              style: GoogleFonts.getFont(
                'Roboto Condensed',
                fontWeight: FontWeight.w900,
                fontSize: 30,
                height: 1.1,
                letterSpacing: -0.9,
                color: Color(0xFF292525),
              ),));
          }
          else {
            return Center(child: CircularProgressIndicator(color: Color(0xFF60E1CB)));
          }
        },
      ),
    );
  }
}
