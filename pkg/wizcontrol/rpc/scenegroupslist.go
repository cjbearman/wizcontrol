package rpc

import (
	"encoding/json"

	"github.com/cjbearman/wizcontrol/pkg/wizcontrol/config"
)

// ScreenGroupsResponse represents the response payload for a request to list available scene groups.
func HandleSceneGroupsListRequest(cnf *config.Config) []byte {
	resp := []string{}

	for name := range cnf.SceneGroups {
		resp = append(resp, name)
	}

	jResp, _ := json.Marshal(resp)
	return jResp
}
