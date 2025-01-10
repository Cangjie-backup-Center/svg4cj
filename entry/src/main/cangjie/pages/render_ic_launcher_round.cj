/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry.pages

import ohos.state_macro_manage.*

@Component
public class RenderIcLauncherRound {
    var model: SVGImageViewModel = SVGImageViewModel()
    @State
    var flag: Bool = false

    var pageInfo: NavPathStack = NavPathStack()

    protected override func aboutToAppear() {
        this.model.setImageRawfile("ic_launcher_round.svg", getContext())
    }

    func build() {
        NavDestination() {
            Column {
                SVGImageView(model: this.model)
            }
        }.onReady({
            context => pageInfo = context.pathStack
        })
    }
}
