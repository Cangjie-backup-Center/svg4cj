/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry.pages

import ohos.state_macro_manage.*

@Component
public class SetCssSample {
    var model: SVGImageViewModel = SVGImageViewModel()
    @State
    var flag: Bool = false

    var pageInfo: NavPathStack = NavPathStack()

    protected override func aboutToAppear() {
        this.model.setImageRawfile("peach.svg", getContext())
    }

    func build() {
        NavDestination() {
            Column {
                Stack() {
                    SVGImageView(model: this.model)
                }
                Button("Image渲染测试").onClick(
                    {
                        =>
                        flag = !flag
                        if (flag) {
                            this.model.setCSS(".peach { stroke: #00ff00; stroke-width: 6.0; }", getContext())
                        } else {
                            this.model.setCSS(".peach { stroke: #ff0000; stroke-width: 6.0; }", getContext())
                        }
                    }
                )
            }
        }.onReady({
            context => pageInfo = context.pathStack
        })
    }
}
