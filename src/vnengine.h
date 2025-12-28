#pragma once

#include <QObject>
#include <QString>
#include <QVector>

struct VNPage {
    QString bg;
    QString effect;
    QString text;
};

class VNEngine : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString backgroundId READ backgroundId NOTIFY pageChanged)
    Q_PROPERTY(QString effectId READ effectId NOTIFY pageChanged)
    Q_PROPERTY(QString fullText READ fullText NOTIFY pageChanged)
    Q_PROPERTY(int visibleChars READ visibleChars NOTIFY visibleCharsChanged)
    Q_PROPERTY(bool lineFinished READ lineFinished NOTIFY visibleCharsChanged)
    Q_PROPERTY(int sceneIndex READ sceneIndex NOTIFY pageChanged)
    Q_PROPERTY(int sceneCount READ sceneCount NOTIFY pageChanged)

public:
    explicit VNEngine(QObject *parent = nullptr);

    QString backgroundId() const;
    QString effectId() const;
    QString fullText() const;

    int visibleChars() const { return m_visibleChars; }
    bool lineFinished() const;
    int sceneIndex() const { return m_index; }
    int sceneCount() const { return m_pages.size(); }
    Q_INVOKABLE void tick(int n = 1);
    Q_INVOKABLE void next();

signals:
    void pageChanged();
    void visibleCharsChanged();

private:
    void buildPages();
    void setIndex(int i);
    void resetTypewriter();

    QVector<VNPage> m_pages;
    int m_index = 0;
    int m_visibleChars = 0;
};
