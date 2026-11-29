// DefaultHeader.qml
//
// This file is part of the UBports Welcome App.
//
// Copyright (c) 2017 UBports https://ubports.com
//
// Maintained by Jan Jakob Sprinz (@NeoTheThird) <jan@ubports.com>
//
// GNU GENERAL PUBLIC LICENSE
//    Version 3, 29 June 2007
//
// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU General Public License for more details.
//
// You should have received a copy of the GNU General Public License
// along with this program.  If not, see <http://www.gnu.org/licenses/>.

import QtQuick 2.12
import Lomiri.Components 1.3

PageHeader {
    id: mainHeader
    title: parent.title

    property bool isRoot: true

    signal aboutRequested()

    trailingActionBar {
        numberOfSlots: isRoot ? 2 : 0
        actions: [
            Action {
                iconName: "info"
                visible: mainHeader.isRoot
                text: i18n.tr("About")
                onTriggered: mainHeader.aboutRequested()
            },
            Action {
                iconName: "webbrowser-app-symbolic"
                text: "ubports.com"
                onTriggered: Qt.openUrlExternally("https://ubports.com")
            },
            Action {
                iconName: "rssreader-app-symbolic"
                text: "Blog"
                onTriggered: Qt.openUrlExternally("https://ubports.com/blog/ubports-blog-1/tag/blogs-2")
            },
            Action {
                iconName: "system-users-symbolic"
                text: i18n.tr("Support Forum")
                onTriggered: Qt.openUrlExternally("https://forums.ubports.com/")
            },
            Action {
                iconName: "torch-on"
                text: i18n.tr("Get involved")
                onTriggered: Qt.openUrlExternally("https://ubports.com/join-us")
            },
            Action {
                iconName: "dekko-app-symbolic"
                text: i18n.tr("Newsletter")
                onTriggered: Qt.openUrlExternally("https://ubports.com")
            },
            Action {
                iconName: "twitter-symbolic"
                text: "Twitter"
                onTriggered: Qt.openUrlExternally("https://twitter.com/ubports")
            }
        ]
    }
}
