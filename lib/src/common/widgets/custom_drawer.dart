import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ikotech/src/common/session_services.dart';
import 'package:ikotech/src/common/utils/colours.dart';
import 'package:ikotech/src/common/utils/constant.dart';
import 'package:ikotech/src/common/utils/functions.dart';
import 'package:ikotech/src/data/model/LoginModel/user_model.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

import '../../../main.dart';
import '../../data/api/custom_item_drawer_api.dart';
import '../../data/bloc/loginState/login_state.dart';
import '../../data/model/customItemModel/custom_item_model.dart';
import '../../screens/profile_update_screen.dart';

// class CustomSideDrawer extends StatefulWidget {
//   final UserModel? userModel;
//   const CustomSideDrawer({super.key, this.userModel});

//   @override
//   State<CustomSideDrawer> createState() => _CustomSideDrawerState();
// }

// class _CustomSideDrawerState extends State<CustomSideDrawer> {
//   List<CustomDrawerItemModel>? _drawerItems;
//   UserModel? userModel;
//   bool _isLoading = true;
//   String? userName = '';
//   @override
//   void initState() {
//     super.initState();
//     userModel = widget.userModel;
//     _loadDrawerItems();
//   }

//   // Future<void> _loadDrawerItems() async {
//   //   final data = await CustomItemDrawerApi.customDrawerItemMethod();
//   //   setState(() {
//   //     _drawerItems = data;
//   //     _isLoading = false;
//   //   });
//   // }

//   Future<void> _loadDrawerItems() async {
//     final data = await CustomItemDrawerApi.customDrawerItemMethod();

//     setState(() {
//       _drawerItems = [];

//       // ✅ Add static items at the top
//       _drawerItems!.addAll([
//         CustomDrawerItemModel(
//           id: "",
//           pageName: "My Profile",
//           pageTitle: "My Profile",
//         ),
//         CustomDrawerItemModel(
//           id: "",
//           pageName: "My Trips",
//           pageTitle: "My Trips",
//         ),
//       ]);

//       // ✅ Add API items (middle section)
//       if (data != null && data.isNotEmpty) {
//         _drawerItems!.addAll(data);
//       }

//       // ✅ Add logout at the end
//       _drawerItems!.add(
//         CustomDrawerItemModel(id: "", pageName: "Logout", pageTitle: "Logout"),
//       );

//       _isLoading = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Padding(
//         padding: const EdgeInsets.only(bottom: 20.0),
//         child: Drawer(
//           width: MediaQuery.of(context).size.width * 0.75,
//           shape: const RoundedRectangleBorder(
//             borderRadius: BorderRadius.horizontal(right: Radius.circular(30)),
//           ),
//           child: FutureBuilder<UserModel?>(
//             future: Provider.of<LoginState>(
//               context,
//               listen: false,
//             ).loadUserData(),
//             builder: (context, snapshot) {
//               if (snapshot.connectionState == ConnectionState.done &&
//                   snapshot.data != null) {
//                 WidgetsBinding.instance.addPostFrameCallback((_) {
//                   setState(() {
//                     userModel = snapshot.data;
//                     userName =
//                         userModel?.user?.name ?? userModel?.user?.email ?? "";
//                   });
//                 });
//               }
//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Close Button
//                   Container(
//                     decoration: BoxDecoration(
//                       color: FunctionsUtils.hexToColor(
//                         Constant.backgroundThemeColor,
//                       ),
//                     ),
//                     alignment: Alignment.topRight,
//                     child: Padding(
//                       padding: const EdgeInsets.only(left: 16, top: 16),
//                       child: Row(
//                         children: [
//                           Expanded(
//                             child: Text(
//                               userName ?? "",
//                               overflow: TextOverflow.ellipsis,
//                               maxLines: 1,
//                               style: TextStyle(
//                                 color: FunctionsUtils.hexToColor(
//                                   Constant.textColour,
//                                 ),
//                                 fontSize: 21,
//                               ),
//                             ),
//                           ),
//                           IconButton(
//                             icon: Icon(
//                               Icons.close,
//                               size: 38,
//                               color: FunctionsUtils.hexToColor(
//                                 Constant.textColour,
//                               ),
//                             ),
//                             onPressed: () => Navigator.of(context).pop(),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   _isLoading
//                       ? Expanded(
//                           child: ListView.builder(
//                             itemCount: 6, // dummy placeholders
//                             itemBuilder: (context, index) {
//                               return _buildShimmerItem();
//                             },
//                           ),
//                         )
//                       : _drawerItems == null || _drawerItems!.isEmpty
//                       ? Expanded(
//                           child: Center(
//                             child: Text("No menu items available."),
//                           ),
//                         )
//                       : Expanded(
//                           child: ListView.builder(
//                             itemCount: _drawerItems!.length,
//                             itemBuilder: (context, index) {
//                               final item = _drawerItems![index];
//                               return _buildMenuItem(item);
//                             },
//                           ),
//                         ),

//                   const Divider(),

//                   // Footer
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 16),
//                     child: Column(
//                       children: [
//                         Text(
//                           "© 2024 ${Constant.companyName}\nAll Rights Reserved.",
//                           textAlign: TextAlign.center,
//                           style: TextStyle(color: Colors.grey, fontSize: 12),
//                         ),
//                         const SizedBox(height: 12),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Image.asset(
//                               'assets/images/makeindia.png', // replace with actual asset path
//                               height: 24,
//                             ),
//                             const SizedBox(width: 16),
//                             Container(
//                               width: 32,
//                               height: 20,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(4),
//                                 color: Colors.orangeAccent,
//                               ),
//                               alignment: Alignment.center,
//                               child: const Text(
//                                 '🇮🇳',
//                                 style: TextStyle(fontSize: 14),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 16),
//                       ],
//                     ),
//                   ),
//                 ],
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildMenuItem(CustomDrawerItemModel item) {
//     return Column(
//       children: [
//         ListTile(
//           title: Text(
//             item.pageName ?? "",
//             style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 18,
//               color: item.pageName == "Logout" ? MyColors.red : null,
//             ),
//           ),
//           trailing: const Icon(Icons.chevron_right),
//           onTap: () {
//             getLog(item.pageName, "item.pageName");
//             if (item.id!.isNotEmpty) {
//               context.push("/drawerItemPage", extra: item);
//             } else {
//               if (item.pageName == "Logout") {
//                 SessionManager.logout();
//               } else if (item.pageName.toString().contains("My Profile")) {
//                 navigatorKey.currentState!.push(
//                   MaterialPageRoute(
//                     builder: (context) => ProfileUpdateScreen(
//                       title: "Update Profile",
//                       userModel: userModel,
//                     ),
//                   ),
//                 );
//               }
//             }
//             // getLog(item.toJson(), "item");
//           },
//         ),
//         const Divider(height: 1),
//       ],
//     );
//   }

//   Widget _buildShimmerItem() {
//     return Column(
//       children: [
//         Shimmer.fromColors(
//           baseColor: Colors.grey.shade300,
//           highlightColor: Colors.grey.shade100,
//           child: ListTile(
//             title: Container(
//               height: 16,
//               color: Colors.white,
//               margin: const EdgeInsets.symmetric(vertical: 4),
//             ),
//             trailing: Container(width: 24, height: 24, color: Colors.white),
//           ),
//         ),
//         const Divider(height: 1),
//       ],
//     );
//   }
// }


class CustomSideDrawer extends StatefulWidget {
  final UserModel? userModel;
  const CustomSideDrawer({super.key, this.userModel});

  @override
  State<CustomSideDrawer> createState() => _CustomSideDrawerState();
}

class _CustomSideDrawerState extends State<CustomSideDrawer> {
  List<CustomDrawerItemModel>? _drawerItems;
  UserModel? userModel;
  bool _isLoading = true;
  String? userName = '';

  @override
  void initState() {
    super.initState();
    userModel = widget.userModel;
    _loadDrawerItems();
  }

  Future<void> _loadDrawerItems() async {
    final data = await CustomItemDrawerApi.customDrawerItemMethod();

    setState(() {
      _drawerItems = [];

      // ✅ Static items at the top with icons
      _drawerItems!.addAll([
        CustomDrawerItemModel(
          id: "",
          pageName: "My Profile",
          pageTitle: "My Profile",
        ),
        CustomDrawerItemModel(
          id: "",
          pageName: "My Trips",
          pageTitle: "My Trips",
        ),
      ]);

      // ✅ API items (middle section)
      if (data != null && data.isNotEmpty) {
        _drawerItems!.addAll(data);
      }

      // ✅ Logout at the end
      _drawerItems!.add(
        CustomDrawerItemModel(id: "", pageName: "Logout", pageTitle: "Logout"),
      );

      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        width: MediaQuery.of(context).size.width * 0.78,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(right: Radius.circular(30)),
        ),
        child: FutureBuilder<UserModel?>(
          future: Provider.of<LoginState>(context, listen: false).loadUserData(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done &&
                snapshot.data != null) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                setState(() {
                  userModel = snapshot.data;
                  userName =
                      userModel?.user?.name ?? userModel?.user?.email ?? "";
                });
              });
            }
            return Column(
              children: [
                // ✅ Gradient Header with Avatar
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        FunctionsUtils.hexToColor(Constant.backgroundThemeColor),
                        FunctionsUtils.hexToColor(Constant.textColour)
                            .withOpacity(0.8),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.person,
                          size: 32,
                          color: FunctionsUtils.hexToColor(Constant.textColour),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          userName ?? "",
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        iconSize: 28,
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),

                // ✅ Drawer Items
                Expanded(
                  child: _isLoading
                      ? ListView.builder(
                          itemCount: 6,
                          itemBuilder: (context, index) => _buildShimmerItem(),
                        )
                      : ListView.builder(
                          itemCount: _drawerItems!.length,
                          itemBuilder: (context, index) {
                            final item = _drawerItems![index];
                            return _buildMenuItem(item);
                          },
                        ),
                ),

                const Divider(),

                // ✅ Footer
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    children: [
                      Text(
                        "© 2024 ${Constant.companyName}\nAll Rights Reserved.",
                        textAlign: TextAlign.center,
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/images/makeindia.png',
                            height: 24,
                          ),
                          const SizedBox(width: 16),
                          Container(
                            width: 32,
                            height: 20,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4),
                              color: Colors.orangeAccent,
                            ),
                            alignment: Alignment.center,
                            child: const Text('🇮🇳', style: TextStyle(fontSize: 14)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // ✅ Drawer Item Builder with Icons & Better Style
  Widget _buildMenuItem(CustomDrawerItemModel item) {
    IconData leadingIcon = Icons.menu; // default icon
    if (item.pageName == "My Profile") leadingIcon = Icons.person;
    else if (item.pageName == "My Trips") leadingIcon = Icons.flight_takeoff;
    else if (item.pageName == "Logout") leadingIcon = Icons.logout;

    return Column(
      children: [
        ListTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: item.pageName == "Logout"
                  ? Colors.red.withOpacity(0.1)
                  : Colors.blueAccent.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              leadingIcon,
              color: item.pageName == "Logout" ? Colors.red : Colors.blueAccent,
              size: 22,
            ),
          ),
          title: Text(
            item.pageName ?? "",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 17,
              color: item.pageName == "Logout" ? Colors.red : Colors.black87,
            ),
          ),
          trailing: const Icon(Icons.chevron_right, color: Colors.grey),
          onTap: () {
            if (item.id!.isNotEmpty) {
              context.push("/drawerItemPage", extra: item);
            } else {
              if (item.pageName == "Logout") {
                SessionManager.logout();
              } else if (item.pageName!.contains("My Profile")) {
                navigatorKey.currentState!.push(
                  MaterialPageRoute(
                    builder: (context) => ProfileUpdateScreen(
                      title: "Update Profile",
                      userModel: userModel,
                    ),
                  ),
                );
              }
            }
          },
        ),
        const Divider(height: 1),
      ],
    );
  }

  // ✅ Shimmer Loader
  Widget _buildShimmerItem() {
    return Column(
      children: [
        Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: ListTile(
            leading: CircleAvatar(backgroundColor: Colors.white, radius: 16),
            title: Container(
              height: 16,
              color: Colors.white,
              margin: const EdgeInsets.symmetric(vertical: 4),
            ),
            trailing: Container(width: 24, height: 24, color: Colors.white),
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}
