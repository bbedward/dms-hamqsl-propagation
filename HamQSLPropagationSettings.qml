import QtQuick
import qs.Common
import qs.Modules.Plugins
import qs.Widgets

PluginSettings {
    id: root

    pluginId: "hamqslPropagation"

    StyledText {
        width: parent.width
        text: "HamQSL Propagation"
        font.pixelSize: Theme.fontSizeLarge
        font.weight: Font.Bold
        color: Theme.surfaceText
    }

    StyledText {
        width: parent.width
        text: "Show solar-terrestrial indices and ham radio HF/VHF propagation from hamqsl.com in DankBar."
        font.pixelSize: Theme.fontSizeSmall
        color: Theme.surfaceVariantText
        wrapMode: Text.WordWrap
    }

    Rectangle {
        width: parent.width
        height: 1
        color: Theme.outline
        opacity: 0.3
    }

    SelectionSetting {
        settingKey: "displayMode"
        label: "Bar Display"
        description: "Choose the compact text shown in DankBar."
        defaultValue: "summary"
        options: [{
            "label": "Compact summary",
            "value": "summary"
        }, {
            "label": "Minimal condition",
            "value": "minimal"
        }, {
            "label": "Icon only",
            "value": "icon"
        }, {
            "label": "Solar indices only",
            "value": "solar"
        }, {
            "label": "Selected HF band only",
            "value": "band"
        }]
    }

    SelectionSetting {
        settingKey: "bandGroup"
        label: "HF Band Group"
        description: "Band group shown in the compact bar text."
        defaultValue: "30m-20m"
        options: [{
            "label": "80m-40m",
            "value": "80m-40m"
        }, {
            "label": "30m-20m",
            "value": "30m-20m"
        }, {
            "label": "17m-15m",
            "value": "17m-15m"
        }, {
            "label": "12m-10m",
            "value": "12m-10m"
        }]
    }

    SelectionSetting {
        settingKey: "timeMode"
        label: "Band Time"
        description: "Use local daytime/nighttime automatically, or pin the selected band display."
        defaultValue: "auto"
        options: [{
            "label": "Auto by local time",
            "value": "auto"
        }, {
            "label": "Day",
            "value": "day"
        }, {
            "label": "Night",
            "value": "night"
        }]
    }

    SliderSetting {
        settingKey: "refreshIntervalMinutes"
        label: "Refresh Interval"
        description: "HamQSL asks consumers to poll no more often than hourly."
        defaultValue: 60
        minimum: 60
        maximum: 180
        unit: "min"
        leftIcon: "schedule"
    }

    ToggleSetting {
        settingKey: "showUpdatedTime"
        label: "Show Fetch Time"
        description: "Display the local fetch time in the widget popout."
        defaultValue: true
    }

}
