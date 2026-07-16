from PySide6.QtCore import Property, QEvent, QObject, Signal
from PySide6.QtGui import QGuiApplication, QKeySequence


# noinspection PyPep8Naming
class FluHotkey(QObject):
    sequenceChanged = Signal()
    nameChanged = Signal()
    isRegisteredChanged = Signal()
    activated = Signal()

    def hotkeyCallback(self):
        self.activated.emit()

    def __init__(self):
        QObject.__init__(self)
        self._sequence: str = ""
        self._name: str = ""
        self._isRegistered: bool = False
        self._keySequence = QKeySequence()
        self._application = None
        self._isEventFilterInstalled: bool = False

        self._ensureEventFilterInstalled()

    def eventFilter(self, watched, event):
        if not self._isRegistered or event.type() != QEvent.Type.KeyPress:
            return False

        pressedKeySequence = QKeySequence(event.keyCombination())
        sequenceMatches = pressedKeySequence.matches(self._keySequence)

        if sequenceMatches == QKeySequence.SequenceMatch.ExactMatch:
            self.hotkeyCallback()

        return False

    def _ensureEventFilterInstalled(self):
        if self._isEventFilterInstalled:
            return True

        application = QGuiApplication.instance()
        if application is None:
            return False

        application.installEventFilter(self)
        self._application = application
        self._isEventFilterInstalled = True
        return True

    def _registerApplicationShortcut(self):
        if not self._ensureEventFilterInstalled():
            self._keySequence = QKeySequence()
            self.isRegistered = False
            return

        sequenceText = self._sequence.strip()
        if not sequenceText:
            self._keySequence = QKeySequence()
            self.isRegistered = False
            return

        keySequence = QKeySequence(sequenceText)
        if keySequence.isEmpty():
            self._keySequence = QKeySequence()
            self.isRegistered = False
            return

        self._keySequence = keySequence
        self.isRegistered = True

    @Property(bool, notify=isRegisteredChanged)
    def isRegistered(self):
        return self._isRegistered

    @isRegistered.setter
    def isRegistered(self, value):
        self._isRegistered = value
        self.isRegisteredChanged.emit()

    @Property(str, notify=nameChanged)
    def name(self):
        return self._name

    @name.setter
    def name(self, value):
        self._name = value
        self.nameChanged.emit()

    @Property(str, notify=sequenceChanged)
    def sequence(self):
        return self._sequence

    @sequence.setter
    def sequence(self, value):
        self._sequence = value or ""
        self._registerApplicationShortcut()
        self.sequenceChanged.emit()
