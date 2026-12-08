cmake_minimum_required(VERSION 3.5)
project(zamarteos-center)

install(FILES manifest.json DESTINATION .)
install(FILES zamarteos.apparmor DESTINATION .)
install(FILES zamarteos-center.desktop DESTINATION .)
install(DIRECTORY qml DESTINATION .)
install(DIRECTORY assets DESTINATION .)
