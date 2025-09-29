import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_map/pages/targat.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class GoogleMapPage extends StatefulWidget {
  const GoogleMapPage({super.key});

  @override
  State<GoogleMapPage> createState() => _GoogleMapPageState();
}

class _GoogleMapPageState extends State<GoogleMapPage> {
  final Completer<GoogleMapController> _mapController =
      Completer<GoogleMapController>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Google Map",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 25,
            color: Colors.red,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: Icon(Icons.fmd_good_outlined),
            onPressed: () {
              setState(() {
                gotoSchool();
              });
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: kCombodiaLocation,
            markers: {
              Marker(
                markerId: MarkerId("_schoolLocation"),
                icon: BitmapDescriptor.defaultMarker,
                position: kschool,
              ),
              Marker(
                markerId: MarkerId("_homeLocation"),
                icon: BitmapDescriptor.defaultMarker,
                position: khouse,
              ),
            },
            onMapCreated: (GoogleMapController controller) {
              _mapController.complete(controller);
            },
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: EdgeInsets.only(left: 5, bottom: 5),
              child: FloatingActionButton.extended(
                onPressed: gotoHome,
                label: Text(""),
                icon: Icon(Icons.home_outlined),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> gotoSchool() async {
    final GoogleMapController controller = await _mapController.future;
    await controller.animateCamera(
      CameraUpdate.newCameraPosition(kCombodiaLocation),
    );
  }

  Future<void> gotoHome() async {
    final GoogleMapController controller = await _mapController.future;
    await controller.animateCamera(CameraUpdate.newCameraPosition(kHome));
  }
}
