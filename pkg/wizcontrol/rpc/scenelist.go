package rpc

import (
	"encoding/json"
	"slices"

	"github.com/cjbearman/wizcontrol/pkg/wizcontrol/config"
)

// ScenesResponse represents the response payload for a request to list available scenes.
func HandleScenesListRequest(cnf *config.Config) []byte {
	resp := []string{}

	for name := range cnf.Scenes {
		resp = append(resp, name)
	}

	slices.Sort(resp)

	jResp, _ := json.Marshal(resp)
	return jResp
}
