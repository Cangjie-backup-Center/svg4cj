/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry.pages

internal import tpc.UIKit.*
internal import tpc.UIKit.display.*
internal import tpc.ImageKit.image.PixelMap
internal import tpc.AbilityKit.UIAbilityContext

internal import svg.*

public func getContext(): UIAbilityContext {
    match (AppStorage.get<UIAbilityContext>("UIAbilityContext")) {
        case Some(UIAbilityContext) => UIAbilityContext
        case None => throw Exception("UIAbilityContext 尚未保存...")
    }
}