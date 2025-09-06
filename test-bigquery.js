const { BigQuery } = require('@google-cloud/bigquery');
const fs = require('fs');
const path = require('path');

async function testConnection() {
  try {
    const keyFile = path.join(__dirname, 'bigquery-key.json');
    console.log('Reading key file from:', keyFile);
    
    const keyContent = JSON.parse(fs.readFileSync(keyFile, 'utf8'));
    console.log('Key file has client_email:', !!keyContent.client_email);
    console.log('Project ID:', keyContent.project_id);
    
    const bigquery = new BigQuery({
      projectId: 'isb-bigquery-project',
      keyFilename: keyFile
    });
    
    const [datasets] = await bigquery.getDatasets();
    console.log('Successfully connected! Found', datasets.length, 'datasets');
    
  } catch (error) {
    console.error('Connection failed:', error.message);
  }
}

testConnection();