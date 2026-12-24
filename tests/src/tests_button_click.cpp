#include "gui/main_window.h"
#include <QLabel>
#include <QPushButton>
#include <QTest>
#include <gtest/gtest.h>

TEST(ButtonClick, ButtonClick)
{
  MainWindow window;

  const QLabel* label = window.findChild<QLabel*>("mLabel");
  EXPECT_EQ("Button not clicked...", label->text());

  QTest::mouseClick(window.findChild<QPushButton*>("mButton"), Qt::LeftButton);

  EXPECT_EQ("Hello, World!", label->text());
}
