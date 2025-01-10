/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package svg

internal import std.regex.Regex
internal import std.convert.*
internal import std.collection.HashMap
internal import std.collection.HashSet
internal import std.collection.ArrayList
internal import std.collection.LinkedList
internal import std.math.*
internal import encoding.base64.*
internal import std.format.*
internal import std.io.*

internal import tpc.UIKit.*
internal import tpc.ImageKit.image.*
internal import tpc.UIKit.display.*
internal import tpc.AbilityKit.*
internal import ohos.prompt_action.*
internal import ohos.base.AppLog

internal import svg.xml.*

extend<T> Option<T> {
    operator func ()(): T {
        this.getOrThrow()
    }
}

func UInt32ToRGB(i: UInt32): String {
    "rgb(${(i & 0xFF0000) >> 16},${(i & 0x00ff00) >> 8},${i & 0x0000ff})"
}

func getContextFont(size: Length, style!: FontStyle = FontStyle.Normal, weight!: FontWeight = FontWeight.Normal, family!: String = "sans-serif"): String {
    let styleStr: String = match (style) {
        case FontStyle.Normal => "normal"
        case FontStyle.Italic => "italic"
        case _ => "normal"
    }
    let weightStr: String = match (weight) {
        case FontWeight.Normal => "normal"
        case FontWeight.Bold => "bold"
        case FontWeight.Bolder => "bolder"
        case FontWeight.Lighter => "lighter"
        case FontWeight.Medium => "medium"
        case FontWeight.Regular => "regular"
        case _ => "normal"
    }
    return styleStr + " " + weightStr + " " + "${size.value}.px " + family
}
