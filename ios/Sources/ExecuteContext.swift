//
//  ExecuteContext.swift
//  tauri-plugin-admob
//
//  Created by Seto Elkahfi on 2025-11-19.
//

import Tauri

final class ExecuteContext: Context {
    
    init(call: Invoke) {
        self.call = call
    }
    
    // MARK: - Private
    
    private let call: Invoke
}
