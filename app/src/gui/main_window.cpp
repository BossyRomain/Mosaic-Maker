#include "gui/main_window.h"
#include "ui_main_window.h"

MainWindow::MainWindow(QWidget* parent)
    : QMainWindow(parent)
    , mUi(std::make_unique<Ui::MainWindow>())
{
  mUi->setupUi(this);

  connect(mUi->mButton, &QPushButton::clicked, this,
          [this]
          {
            mUi->mLabel->setText("Hello, World!");
          });

  mUi->mLabel->setText("Button not clicked...");
}

MainWindow::~MainWindow()
{
}
