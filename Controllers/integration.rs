use reqwest::Client;
use serde_json::json;

pub struct MoonGateRustBridge {
    client: Client,
    base_url: String,
}

impl MoonGateRustBridge {
    pub fn new(base_url: &str) -> Self {
        Self {
            client: Client::new(),
            base_url: base_url.to_string(),
        }
    }

    pub async fn send_task(&self, task_name: &str) -> Result<String, reqwest::Error> {
        let url = format!("{}/bridge/rust", self.base_url);
        let payload = json!({ "task": task_name });

        let res = self.client.post(&url)
            .json(&payload)
            .send()
            .await?
            .text()
            .await?;

        Ok(res)
    }
}