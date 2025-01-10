/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry.pages

import ohos.state_macro_manage.*

@Component
public class SetSvgSample {
    @State
    var model: SVGImageViewModel = SVGImageViewModel()

    var pageInfo: NavPathStack = NavPathStack()

    func build() {
        NavDestination() {
            Stack() {
                SVGImageView(model: getData())
            }.height(100.percent).padding(top: 40).margin(bottom: 20)
        }.onReady({
            context => pageInfo = context.pathStack
        })
    }

    public func getData(): SVGImageViewModel {
        let abilityContext: UIAbilityContext = getContext()
        let value: Array<UInt8> = abilityContext.resourceManager.getRawFileContent("merman.svg")
        let data = String.fromUtf8(value)
        SVG.getFromString(
            data,
            {
                svg => launch {
                    this.model.setSVG(svg, abilityContext)
                }
            }
        )
        return this.model
    }
}
