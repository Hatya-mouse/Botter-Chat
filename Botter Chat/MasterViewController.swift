//
//  MasterViewController.swift
//  Botter Chat
//
//  Created by Shuntaro Kasatani on 4/24/20.
//  Copyright © 2020 Shuntaro Kasatani. All rights reserved.
//

import UIKit
import Foundation

class MasterViewController: UITableViewController {
    
    // MARK: MasterViewController
    
    let libPath = NSHomeDirectory() + "/Library/Preferences"

    var detailViewController: DetailViewController? = nil
    lazy var objects: Array<String> = [""]

    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        navigationItem.leftBarButtonItem = editButtonItem
        
        objects.removeAll()
        do {
            objects.append(contentsOf: try FileManager.default.contentsOfDirectory(atPath: libPath))
            print("Scceeded")
        } catch {
            print("Failed")
        }
        
        if objects.count == 0 {
            objects.append("ユーザー1")
            do {
                try self.save(name: "ユーザー1")
            } catch {
                print("ユーザーを作成できませんでした。")
                
            }
        }

        let addButton = UIBarButtonItem(barButtonSystemItem: .add, target: self, action: #selector(insertNewObject(_:)))
        navigationItem.rightBarButtonItem = addButton
        if let split = splitViewController {
            let controllers = split.viewControllers
            detailViewController = (controllers[controllers.count-1] as! UINavigationController).topViewController as? DetailViewController
        }
    }
    
    func save(name: String) -> Bool {
        let dataString: Data = "".data(using: .utf8)!
        //pngで保存する場合
        let pngImageData = NSData(data: dataString)
        do {
            try pngImageData.write(to: URL(fileURLWithPath: libPath + name))
        } catch {
            //エラー処理
            return false
        }
        return true
    }

    override func viewWillAppear(_ animated: Bool) {
        clearsSelectionOnViewWillAppear = splitViewController!.isCollapsed
        super.viewWillAppear(animated)
    }

    @objc func insertNewObject(_ sender: Any) {
        let alert: UIAlertController = UIAlertController(title: "新規ユーザー", message: "", preferredStyle: UIAlertController.Style.alert)
        alert.addTextField { (textField: UITextField!) in
            textField.placeholder = "ユーザー名を入力"
        }
        let okAction: UIAlertAction = UIAlertAction(title: "追加", style: UIAlertAction.Style.default, handler:{
            (action: UIAlertAction!) -> Void in
            let name: String = alert.textFields!.first!.text!
            do {
                try self.save(name: name)
            } catch {
                print("ユーザーを作成できませんでした。")
            }
            self.objects.insert(name, at: 0)
            let indexPath = IndexPath(row: 0, section: 0)
            self.tableView.insertRows(at: [indexPath], with: .automatic)
        })
        
        let canselAction: UIAlertAction = UIAlertAction(title: "キャンセル", style: UIAlertAction.Style.cancel)
        
        alert.addAction(canselAction)
        alert.addAction(okAction)

        self.present(alert, animated: true, completion: nil)
    }

    // MARK: - Segues

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showDetail" {
            if let indexPath = tableView.indexPathForSelectedRow {
                let object = objects[indexPath.row]
                let controller = (segue.destination as! UINavigationController).topViewController as! DetailViewController
                controller.detailItem = object
                controller.navigationItem.leftBarButtonItem = splitViewController?.displayModeButtonItem
                controller.navigationItem.leftItemsSupplementBackButton = true
                detailViewController = controller
            }
        }
    }

    // MARK: - Table View

    override func numberOfSections(in tableView: UITableView) -> Int {
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return objects.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        let object = objects[indexPath.row]
        cell.textLabel!.text = object.description
        return cell
    }

    override func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        // Return false if you do not want the specified item to be editable.
        if objects.count == 1 {
            return false
        } else {
            return true
        }
    }

    override func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        do {
            try FileManager.default.removeItem(atPath: libPath + objects[indexPath.row])
        } catch {
            // エラー処理
        }
        objects.remove(at: indexPath.row)
        tableView.reloadData()
    }
    
    func createDirectory(atPath: String) -> Bool {
        // ディレクトリを作成します。
        let fileManager = FileManager.default
        do {
            try fileManager.createDirectory(at: URL(fileURLWithPath: atPath), withIntermediateDirectories: true, attributes: nil)
        } catch {
            // エラーの場合
            return false
        }
        return true
    }


}

