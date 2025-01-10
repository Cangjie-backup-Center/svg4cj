/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry.pages

import ohos.state_macro_manage.*

@Component
public class getSVGPixelMap {
    @State
    var pixels: ?PixelMap = Option<PixelMap>.None

    @State
    var model: SVGImageViewModel = SVGImageViewModel()

    @State
    var model2: SVGImageViewModel = SVGImageViewModel()

    var pageInfo: NavPathStack = NavPathStack()

    func build() {
        NavDestination() {
            Column() {
                Button("点击").onClick(
                    {
                        =>
                        let abilityContext: UIAbilityContext = getContext()
                        let value: Array<UInt8> = abilityContext
                            .resourceManager
                            .getRawFileContent("ic_launcher_round.svg")
                        let pixelmap = model.getSVGPixelMap(value, abilityContext)
                        this.pixels = pixelmap
                    }
                )
                if (let Some(v) <- pixels) {
                    Image(v).width(400).height(400).border(width: 1.vp, color: Color(0x000000))
                }
            }.height(100.percent)
        }.onReady({
            context => pageInfo = context.pathStack
        })
    }
}
