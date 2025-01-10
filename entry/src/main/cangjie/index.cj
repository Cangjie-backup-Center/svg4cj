/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*

@HybridComponentEntry
@Component
class Index {
    let routerStack: NavPathStack = NavPathStack()

    @Builder
    func pageMap(name: String) {
        if (name == "RenderIcLauncherRound") {
            RenderIcLauncherRound()
        } else if (name == "SetCssSample") {
            SetCssSample()
        } else if (name == "SetFromStringSample") {
            SetFromStringSample()
        } else if (name == "SetImageResourceSample") {
            SetImageResourceSample()
        } else if (name == "SetSvgSample") {
            SetSvgSample()
        } else if (name == "getSVGPixelMap") {
            getSVGPixelMap()
        }
    }

    func build() {
        Navigation(routerStack) {
            Scroll() {
                Column {
                    Button("RenderIcLauncherRound")
                        .fontSize(14)
                        .onClick {
                            => routerStack.pushPath(NavPathInfo(name: "RenderIcLauncherRound", param: ""))
                        }
                    Button("SetCssSample")
                        .fontSize(14)
                        .onClick {
                            => routerStack.pushPath(NavPathInfo(name: "SetCssSample", param: ""))
                        }
                    Button("SetFromStringSample")
                        .fontSize(14)
                        .onClick {
                            => routerStack.pushPath(NavPathInfo(name: "SetFromStringSample", param: ""))
                        }
                    Button("SetImageResourceSample")
                        .fontSize(14)
                        .onClick {
                            => routerStack.pushPath(NavPathInfo(name: "SetImageResourceSample", param: ""))
                        }
                    Button("SetSvgSample")
                        .fontSize(14)
                        .onClick {
                            => routerStack.pushPath(NavPathInfo(name: "SetSvgSample", param: ""))
                        }
                    Button("getSVGPixelMap")
                        .fontSize(14)
                        .onClick {
                            => routerStack.pushPath(NavPathInfo(name: "getSVGPixelMap", param: ""))
                        }
                }.width(100.percent).backgroundColor(Color(0xFFF1A493))
            }.scrollable(ScrollDirection.Vertical)
        }.navDestination(bind<String>(pageMap, this))
    }
}
