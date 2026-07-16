from PySide6.QtCore import QObject, Signal, Property, QTranslator, Slot
from PySide6.QtGui import QGuiApplication
from PySide6.QtQml import QQmlEngine

from FluentUI.Singleton import Singleton
from example.helper.SettingsHelper import SettingsHelper


@Singleton
class TranslateHelper(QObject):
    currentChanged = Signal()
    languagesChanged = Signal()

    def __init__(self):
        QObject.__init__(self, QGuiApplication.instance())
        self._engine = None
        self._translator = None
        self._current = None
        self._languages = None
        self._languages = ['en_US', 'zh_CN']
        self._current = SettingsHelper().getLanguage()

    @Property(str, notify=currentChanged)
    def current(self):
        return self._current

    @current.setter
    def current(self, value):
        if self._current != value:
            self._current = value
            self._loadTranslation()
            self.currentChanged.emit()

    @Property(list, notify=languagesChanged)
    def languages(self):
        return self._languages

    @languages.setter
    def languages(self, value):
        self._languages = value
        self.languagesChanged.emit()

    def _loadTranslation(self):
        """加载当前语言的翻译文件并刷新 QML 界面"""
        if self._engine is None or self._translator is None:
            return
        # 加载新的翻译文件
        if self._translator.load(f":/example/i18n/example_{self._current}.qm"):
            # 触发 QML 界面重新翻译
            self._engine.retranslate()

    def init(self, engine: QQmlEngine):
        self._engine = engine
        self._translator = QTranslator()
        QGuiApplication.installTranslator(self._translator)
        self._loadTranslation()
